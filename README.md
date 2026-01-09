🧬 RickAndMortyDemo

Modular SwiftUI App · MVVM Architecture · Async/Await Networking · Secure API Configuration

RickAndMortyDemo is a modular iOS application built with SwiftUI and designed to demonstrate a clean, scalable architecture suitable for real production projects.

The app includes two independent feature modules:
	•	Rick & Morty Module — loads and displays characters from a public API
	•	Superheroes Module — searches superheroes using a secure token stored in .xcconfig

Although the project is educational, it follows industry-standard engineering practices: modular separation, isolated networking, clean MVVM, and proper configuration management.

🚀 Key Features

Rick & Morty
	•	Paginated character loading
	•	Clean decoding using Codable
	•	Detail screens with remote images
	•	Graceful error handling

Superheroes
	•	Search superheroes by name
	•	Detailed hero profile view
	•	Backend error mapping
	•	Secure API token injection through .xcconfig
🧱 Architecture Overview

1. Modular Structure

Each feature module contains its own:
	•	Models
	•	Networking layer
	•	ViewModels
	•	SwiftUI Views

This enables easy scaling, refactoring, and testing — similar to production architecture used in mid-sized iOS apps.

2. MVVM Done Right

The project uses a clean MVVM approach:
	•	ViewModel manages async work and state
	•	Views remain lightweight and declarative
	•	Networking is dependency-injected (easy to mock in tests)
	•	No shared global mutable state
3. Isolated Networking Layer

All API calls go through a unified NetworkClient that provides:
	•	URLSession with async/await
	•	Centralized HTTP validation
	•	Error mapping
	•	JSON decoding via Codable

This mirrors the structure used in production-grade iOS applications.

🔐 Secure Configuration

API keys are not stored in the codebase.
	•	Secrets.xcconfig holds the sensitive token
	•	.gitignore prevents committing secret files
	•	App loads the token dynamically using Info.plist → AppConfig

This demonstrates proper secret handling — a detail interviewers always appreciate.
