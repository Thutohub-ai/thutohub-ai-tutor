ThutoHub – Real-Time AI Tutor for African Students
Overview
ThutoHub is a real-time AI tutoring platform designed to support students in South Africa and across Africa by providing accessible academic assistance.
Many students face challenges such as overcrowded classrooms, limited access to tutoring, and lack of individualized academic support. ThutoHub aims to bridge this gap by providing an AI-powered learning assistant that can help students understand concepts, solve problems, and interact with educational content in real time.
Our mission is to democratize access to quality academic support using artificial intelligence.
Problem
Education systems in many developing regions face several challenges:
•	Large class sizes with limited teacher attention
•	Limited access to private tutoring
•	Students struggling with homework without support
•	Unequal access to quality educational resources
These challenges are particularly visible in South Africa where learners often require additional academic assistance outside the classroom.
Solution
ThutoHub provides a real-time AI tutor that allows students to:
•	Ask academic questions
•	Receive step-by-step explanations
•	Get homework assistance
•	Interact with an AI learning assistant
The system is designed to enable natural interactions between students and AI, allowing learners to receive immediate academic support.

Architecture
The system uses a cloud-native architecture built on Google Cloud.
Workflow
1.	Student interacts with the frontend interface.
2.	The request is sent to the backend API.
3.	The backend processes the prompt.
4.	The request is sent to the AI model.
5.	The model generates a response.
6.	The response is returned to the student.

Technology Stack
This project integrates several technologies:
Frontend
•	Progressive Web App (PWA)
Backend
•	Python
•	FastAPI
Cloud Infrastructure
•	Google Cloud Run
Artificial Intelligence
•	Gemini
•	Vertex AI
Version Control
•	GitHub

Live Agent Concept
ThutoHub was built as part of a hackathon focused on Live AI Agents.
The platform explores how students can interact naturally with an AI tutor that:
•	responds in real time
•	can be interrupted with follow-up questions
•	assists learners dynamically during study sessions
This approach enables more interactive and personalized learning experiences.

Technical Challenge
During deployment we encountered repeated 500 Internal Server Errors while connecting the backend to the AI model through Vertex AI.
The errors appeared to originate from gRPC communication and model access issues.
To diagnose the problem we implemented:
•	backend logging
•	retry logic
•	structured error handling
Although the issue persisted, this process provided valuable insight into deploying AI systems on cloud infrastructure.

Future Development
Future versions of ThutoHub aim to include:
•	real-time voice tutoring
•	image-based homework assistance
•	multilingual support for African languages
•	personalized learning pathways
•	support for multiple education systems across Africa

Impact
ThutoHub has the potential to support:
•	under-resourced schools
•	rural learners
•	students without access to tutoring
AI-powered tutoring systems can help scale educational support to thousands of learners simultaneously.

Demo
Hackathon Presentation Video
https://vimeo.com/1173746150?fl=pl&fe=cm
Author
Preferance Chihumura

Vision
Education should not depend on geography, income, or access to tutoring.
Artificial intelligence gives us the opportunity to expand access to learning for millions of students.
ThutoHub is a step toward that future.
