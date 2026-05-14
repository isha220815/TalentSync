package com.univ.service;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.io.*;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;

/**
 * AI service that enhances resume content using OpenAI API.
 * Falls back to the original text if no API key is configured.
 */
@Service
public class ResumeAIService {

    @Value("${openai.api.key:}")
    private String openAiApiKey;

    public String enhanceSummary(String rawSummary, String jobTitle) {
        if (openAiApiKey == null || openAiApiKey.isBlank()) {
            return rawSummary; // graceful fallback
        }
        String prompt = "Rewrite the following professional summary for a " + jobTitle
                + " role. Make it concise, impactful, and ATS-friendly (2-3 sentences):\n\n" + rawSummary;
        return callOpenAI(prompt, rawSummary);
    }

    public String enhanceExperience(String rawExperience) {
        if (openAiApiKey == null || openAiApiKey.isBlank()) {
            return rawExperience;
        }
        String prompt = "Rewrite the following work experience section using strong action verbs and quantifiable achievements. "
                + "Keep it professional and concise:\n\n" + rawExperience;
        return callOpenAI(prompt, rawExperience);
    }

    private String callOpenAI(String prompt, String fallback) {
        try {
            URL url = new URL("https://api.openai.com/v1/chat/completions");
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Authorization", "Bearer " + openAiApiKey);
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setDoOutput(true);
            conn.setConnectTimeout(10000);
            conn.setReadTimeout(20000);

            String escapedPrompt = prompt.replace("\\", "\\\\").replace("\"", "\\\"")
                    .replace("\n", "\\n").replace("\r", "");

            String body = "{\"model\":\"gpt-3.5-turbo\","
                    + "\"messages\":[{\"role\":\"user\",\"content\":\"" + escapedPrompt + "\"}],"
                    + "\"max_tokens\":400,\"temperature\":0.7}";

            try (OutputStream os = conn.getOutputStream()) {
                os.write(body.getBytes(StandardCharsets.UTF_8));
            }

            int status = conn.getResponseCode();
            InputStream is = (status == 200) ? conn.getInputStream() : conn.getErrorStream();

            StringBuilder response = new StringBuilder();
            try (BufferedReader br = new BufferedReader(new InputStreamReader(is, StandardCharsets.UTF_8))) {
                String line;
                while ((line = br.readLine()) != null) response.append(line);
            }

            if (status == 200) {
                return extractContent(response.toString(), fallback);
            }
        } catch (Exception e) {
            // silently fall back
        }
        return fallback;
    }

    private String extractContent(String json, String fallback) {
        // Simple extraction: find "content":"..." in the response
        int idx = json.indexOf("\"content\":");
        if (idx == -1) return fallback;
        int start = json.indexOf("\"", idx + 10) + 1;
        int end = json.indexOf("\"", start);
        if (start <= 0 || end <= start) return fallback;
        return json.substring(start, end)
                .replace("\\n", "\n")
                .replace("\\\"", "\"")
                .replace("\\\\", "\\");
    }
}
