# Gemini Code-Context File

This file provides a comprehensive overview of the `dart_genai` project, designed to give Gemini a deep understanding of the codebase for more effective and context-aware assistance.

## Project Overview

This is a command-line Dart application that leverages the `dartantic_ai` package to interact with generative AI models. The main entry point in `bin/dart_genai.dart` demonstrates how to send a request to an AI service (configured for 'openai') and stream the response. The project is structured as a standard Dart package with separate directories for executable code, library logic, and tests.

### Key Technologies

*   **Language:** Dart
*   **Core Logic:** `dartantic_ai` for AI model interaction
*   **Dependencies:**
    *   `dartantic_interface`: Provides data structures for AI communication.
    *   `dio`: Used for making HTTP requests.
    *   `path`: For file system path manipulation.
*   **Testing:** `package:test`
*   **Linting:** `package:lints` with the recommended ruleset.

## Building and Running

### Setup

Install the project dependencies:

```sh
dart pub get
```

### Running the Application

Execute the main application script:

```sh
dart run bin/dart_genai.dart
```

### Running Tests

Run the unit tests for the project:

```sh
dart test
```

## Development Conventions

*   **Coding Style:** The project adheres to the `recommended` set of lints from the `package:lints`, promoting a consistent and idiomatic Dart coding style. All new code should conform to these linting rules.
*   **Structure:**
    *   `bin/`: Contains the main executable script.
    *   `lib/`: Intended for core library functions and modules.
    *   `test/`: Contains unit tests for the code in `lib/`.
*   **Testing:** Tests are written using the `package:test` framework. New features should be accompanied by corresponding tests.
