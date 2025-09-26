# Test-1 Repository

A simple .NET console application for testing and learning purposes.

## Overview

This repository contains a basic .NET 8.0 console application that demonstrates counting from 1 to 100. It serves as a practice project for:

- .NET development
- Git workflow
- Code review processes
- GitHub Copilot integration

## Project Structure

```
test-1/
├── .github/
│   └── copilot-instructions.md  # GitHub Copilot configuration and guidelines
├── CounterApp/
│   ├── Program.cs               # Main console application
│   ├── CounterApp.csproj        # Project configuration
│   ├── bin/                     # Build output (generated)
│   └── obj/                     # Build artifacts (generated)
├── test.md                      # Test documentation
├── README.md                    # This file
└── .git/                        # Git repository data
```

## Getting Started

### Prerequisites

- [.NET 8.0 SDK](https://dotnet.microsoft.com/download) or later
- Git (for version control)

### Running the Application

1. Clone the repository:
   ```bash
   git clone https://github.com/ngohung240876-ux/test-1.git
   cd test-1
   ```

2. Navigate to the application directory:
   ```bash
   cd CounterApp
   ```

3. Build and run the application:
   ```bash
   dotnet run
   ```

   Or build first, then run:
   ```bash
   dotnet build
   dotnet run
   ```

### Expected Output

The application will output numbers from 1 to 100:

```
Counting from 1 to 100:

Count: 1
Count: 2
Count: 3
...
Count: 100

Counting complete!
```

## Development

### Building the Project

```bash
cd CounterApp
dotnet build
```

### Running Tests

Currently, no tests are implemented. To add tests:

```bash
# Create a test project
dotnet new xunit -n CounterApp.Tests
cd CounterApp.Tests
dotnet add reference ../CounterApp/CounterApp.csproj
```

### Code Style

This project follows Microsoft C# coding conventions. Please refer to the [Copilot Instructions](.github/copilot-instructions.md) for detailed guidelines.

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/your-feature`)
3. Make your changes
4. Follow the code review guidelines in `.github/copilot-instructions.md`
5. Commit your changes (`git commit -m 'Add your feature'`)
6. Push to the branch (`git push origin feature/your-feature`)
7. Create a Pull Request

## Resources

- [.NET Documentation](https://docs.microsoft.com/en-us/dotnet/)
- [C# Programming Guide](https://docs.microsoft.com/en-us/dotnet/csharp/)
- [GitHub Copilot Documentation](https://docs.github.com/en/copilot)

## License

This is a test project for learning purposes.