# AI Resume Generator Feature

## Overview
This feature allows job seekers to generate professional, AI-enhanced resumes using customizable templates.

## Features

### 1. **Three Professional Templates**
   - **Modern**: Clean gradient header with blue accent colors
   - **Classic**: Traditional serif font with formal styling
   - **Creative**: Two-column layout with dark sidebar

### 2. **AI Enhancement** (Optional)
   - Automatically improves professional summary with industry keywords
   - Enhances work experience with strong action verbs
   - Requires OpenAI API key (gracefully falls back to original text if not configured)

### 3. **User-Friendly Workflow**
   - **Step 1**: Choose a template with live preview
   - **Step 2**: Fill in personal details, skills, experience, education
   - **Step 3**: View generated resume and download

### 4. **Export Options**
   - **Print/Save as PDF**: Use browser's print dialog (Ctrl+P)
   - **Download HTML**: Get a standalone HTML file

## Setup

### 1. Configure OpenAI API (Optional)
Edit `src/main/resources/application.properties`:
```properties
openai.api.key=sk-your-api-key-here
```

If you don't have an API key, the feature still works — it just won't enhance the text with AI.

### 2. Access the Feature
Navigate to: `http://localhost:8080/ai_resume`

Or click **"AI Resume"** in the navigation menu.

## Technical Details

### New Files Created
- `src/main/java/com/univ/controller/ResumeController.java` - Handles resume generation and download
- `src/main/java/com/univ/service/ResumeAIService.java` - OpenAI integration for text enhancement
- `src/main/webapp/views/ai_resume.jsp` - Frontend UI with template selection

### Modified Files
- `src/main/java/com/univ/controller/IndexController.java` - Removed duplicate mappings
- `src/main/resources/application.properties` - Added OpenAI key config
- `src/main/webapp/views/header.jsp` - Already had AI Resume link

## Usage Example

1. **Select Template**: Click on "Modern", "Classic", or "Creative"
2. **Fill Form**:
   - Name: John Doe
   - Job Title: Full Stack Developer
   - Skills: Java, Spring Boot, React, MySQL
   - Experience: Describe your work history
   - Education: Your degree and university
3. **Generate**: Click "Generate AI Resume"
4. **Download**: Use "Print/Save PDF" or "Download HTML"

## AI Enhancement Details

When an OpenAI API key is configured:
- **Summary**: Rewritten to be concise, impactful, and ATS-friendly
- **Experience**: Enhanced with action verbs and quantifiable achievements

The AI calls use GPT-3.5-turbo with a 10-second timeout. If the API fails or is not configured, the original text is used.

## Browser Compatibility
- Chrome, Edge, Firefox, Safari (latest versions)
- Print-to-PDF works on all modern browsers

## Future Enhancements
- Add more templates (Minimalist, Executive, etc.)
- Support for multiple languages
- LinkedIn profile import
- ATS score checker
- Custom color themes
