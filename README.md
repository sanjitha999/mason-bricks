# Flutter Starter Mason Bricks

A comprehensive collection of Mason bricks for quickly scaffolding Flutter projects with best practices for coding rounds and rapid prototyping.

## 🚀 Quick Setup

### 1. Install Mason CLI
```bash
dart pub global activate mason_cli
```

### 2. Add Mason to PATH (Essential for Global Access)

#### For Zsh users (macOS default):
Add this line to your `~/.zshrc` file:
```bash
echo 'export PATH="$PATH":"$HOME/.pub-cache/bin"' >> ~/.zshrc
source ~/.zshrc
```

#### For Bash users:
Add this line to your `~/.bashrc` or `~/.bash_profile`:
```bash
echo 'export PATH="$PATH":"$HOME/.pub-cache/bin"' >> ~/.bashrc
source ~/.bashrc
```

#### Manual method (any shell):
1. Open your shell configuration file:
   - **Zsh**: `nano ~/.zshrc` or `vim ~/.zshrc`
   - **Bash**: `nano ~/.bashrc` or `nano ~/.bash_profile`
   - **Fish**: `nano ~/.config/fish/config.fish`

2. Add this line:
   ```bash
   export PATH="$PATH":"$HOME/.pub-cache/bin"
   ```

3. Reload your shell:
   ```bash
   source ~/.zshrc    # for Zsh
   source ~/.bashrc   # for Bash
   ```

### 3. Verify Installation
```bash
mason --version
```
If this command works, Mason is properly installed and accessible globally!

### 4. Make Bricks Available Globally

#### Option A: Global Installation (Recommended)
```bash
# Clone or download this repository to a permanent location
git clone https://github.com/yourusername/mason-bricks.git ~/.mason-bricks

# Initialize mason globally (creates ~/.mason directory)
mason init

# Add the flutter_starter brick globally
mason add flutter_starter --path ~/.mason-bricks/flutter_starter

# Verify it's added
mason list
```

Now you can use `mason make flutter_starter` from anywhere on your system!

#### Option B: Local Usage
```bash
# Navigate to this directory whenever you want to create new projects
cd ~/mason-bricks
mason make flutter_starter
```

### 5. Quick Global Usage Test
```bash
# Create a test directory
mkdir ~/test-mason && cd ~/test-mason

# Generate a Flutter project (should work from anywhere now)
mason make flutter_starter
```

## 📦 Available Bricks

### `flutter_starter`

A comprehensive Flutter starter template that includes:

- ✅ **Project Structure**: Clean architecture with `core`, `features`, and `shared` folders
- ✅ **Dependency Injection**: GetIt + Injectable setup
- ✅ **State Management**: BLoC pattern with Freezed
- ✅ **Navigation**: Simple named routes with `onGenerateRoute`
- ✅ **Theme**: Light and dark theme support
- ✅ **Code Generation**: Freezed, Json Serializable, Injectable ready
- ✅ **Networking**: Dio setup
- ✅ **Local Storage**: SharedPreferences integration
- ✅ **Error Handling**: Failure classes with Freezed
- ✅ **Linting**: Comprehensive analysis options
- ✅ **Testing**: Test structure and dependencies

### Generated Structure
```
lib/
├── core/
│   ├── constants/          # App constants
│   ├── di/                 # Dependency injection setup
│   ├── errors/             # Error/failure classes
│   ├── navigation/         # App routing
│   ├── theme/              # App theming
│   └── utils/              # Utility functions
├── features/
│   └── [feature_name]/
│       ├── data/
│       │   ├── datasources/
│       │   ├── repositories/
│       │   └── services/
│       ├── domain/
│       │   ├── entities/
│       │   ├── repositories/
│       │   └── usecases/
│       └── presentation/
│           ├── bloc/       # BLoC with Freezed events/states
│           ├── pages/      # UI pages
│           └── widgets/    # Feature-specific widgets
└── shared/
    ├── models/             # Shared data models
    └── widgets/            # Reusable widgets
```

## 🛠 Usage

### Using flutter_starter

```bash
# Navigate to your mason bricks directory
cd ~/mason-bricks

# Generate a new Flutter project
mason make flutter_starter
```

You'll be prompted for:
- **Project Name**: `my_awesome_app`
- **Feature Name**: `auth`, `dashboard`, `profile`, etc.
- **Organization**: `com.example`, `com.yourcompany`
- **Description**: Brief project description
- **Include Tests**: `Y/n`
- **Theme Name**: `AppTheme`, `MyAppTheme`, etc.

### Example
```bash
mason make flutter_starter
? What is your project name? banking_app
? What is your initial feature name? auth
? What is your organization identifier? com.mycompany
? What is your project description? A modern banking application
? Include test structure? Yes
? What should the theme class be called? BankingTheme
```

This generates a complete Flutter project with:
- Package name: `banking_app`
- Main feature: `auth` with full BLoC setup
- Theme: `BankingTheme` with light/dark modes
- All dependencies configured in `pubspec.yaml`
- Ready to run after `flutter pub get`

## 🔧 After Generation

1. **Install dependencies**:
   ```bash
   flutter pub get
   ```

2. **Generate code** (for Freezed, Injectable, etc.):
   ```bash
   dart run build_runner build
   ```

3. **Run the app**:
   ```bash
   flutter run
   ```

## 📝 Dependencies Included

### Core Dependencies
- `flutter_bloc` - State management
- `get_it` + `injectable` - Dependency injection
- `freezed_annotation` + `json_annotation` - Code generation
- `dio` - HTTP client
- `shared_preferences` - Local storage
- `connectivity_plus` - Network status
- `equatable` - Value equality

### Dev Dependencies
- `build_runner` - Code generation runner
- `freezed` + `json_serializable` + `injectable_generator` - Code generators
- `bloc_test` + `mocktail` - Testing
- `flutter_lints` - Linting rules

## 🎯 Perfect for

- **Coding Interviews**: Quick project setup with best practices
- **Hackathons**: Rapid prototyping with solid architecture
- **Learning**: Understanding Flutter project structure
- **Side Projects**: Professional setup without the boilerplate

## 🔄 Next Steps

After generating your project:

1. **Add more features**: Use the same clean architecture pattern
2. **Implement your business logic**: Replace the sample BLoC logic
3. **Add more routes**: Extend the navigation setup
4. **Customize theme**: Modify colors and styling
5. **Add tests**: Use the included test structure

## 🤝 Contributing

Want to improve these bricks or add new ones? Feel free to:
- Add more brick templates
- Improve existing templates
- Add more dependencies or configurations
- Create specialized bricks for specific use cases

Happy coding! 🚀 