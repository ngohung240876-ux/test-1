# GitHub Copilot Instructions

## Project Overview

This repository contains a test project with a .NET console application that demonstrates basic counting functionality. The project serves as a learning environment for .NET development and Git workflow practices.

## Project Structure

```
test-1/
├── .github/
│   └── copilot-instructions.md
├── CounterApp/
│   ├── Program.cs              # Main console application
│   ├── CounterApp.csproj       # Project configuration
│   └── bin/                    # Build output
├── test.md                     # Documentation
└── README.md                   # Project readme
```

## Development Guidelines

### Language and Framework Standards
- **Primary Language**: C# with .NET 8.0
- **Code Style**: Follow Microsoft C# coding conventions
- **Naming Conventions**: 
  - PascalCase for classes, methods, and properties
  - camelCase for local variables and fields
  - Use meaningful, descriptive names

### Best Practices
- Write clean, readable, and maintainable code
- Include appropriate comments for complex logic
- Use proper error handling where applicable
- Follow SOLID principles
- Prefer modern C# features and syntax

### Testing and Quality
- Write unit tests for business logic
- Ensure code builds without warnings
- Test edge cases and error scenarios
- Use descriptive test method names

## Code Review Guide

### Before Submitting Code for Review

#### Pre-Review Checklist
- [ ] Code compiles without errors or warnings
- [ ] All tests pass
- [ ] Code follows project naming conventions
- [ ] No sensitive information (passwords, API keys) is included
- [ ] Code is properly formatted and indented
- [ ] Unnecessary commented code is removed
- [ ] Commit messages are clear and descriptive

### What to Look For in Code Reviews

#### Functionality
- [ ] **Correctness**: Does the code do what it's supposed to do?
- [ ] **Edge Cases**: Are edge cases handled appropriately?
- [ ] **Error Handling**: Are exceptions caught and handled properly?
- [ ] **Performance**: Is the code efficient? Are there any obvious performance bottlenecks?

#### Code Quality
- [ ] **Readability**: Is the code easy to read and understand?
- [ ] **Maintainability**: Will this code be easy to modify in the future?
- [ ] **Reusability**: Can common functionality be extracted into reusable components?
- [ ] **Complexity**: Is the code unnecessarily complex? Can it be simplified?

#### Architecture and Design
- [ ] **Single Responsibility**: Does each class/method have a single, well-defined purpose?
- [ ] **DRY Principle**: Is there any duplicated code that should be refactored?
- [ ] **SOLID Principles**: Does the code follow good object-oriented design principles?
- [ ] **Separation of Concerns**: Are different aspects of the application properly separated?

#### Security and Safety
- [ ] **Input Validation**: Are user inputs properly validated?
- [ ] **SQL Injection**: Are database queries parameterized?
- [ ] **XSS Prevention**: Are outputs properly encoded?
- [ ] **Authentication/Authorization**: Are security measures properly implemented?

#### Documentation and Comments
- [ ] **Code Comments**: Are complex algorithms or business logic adequately commented?
- [ ] **API Documentation**: Are public methods and classes documented?
- [ ] **README Updates**: Is documentation updated to reflect changes?
- [ ] **Comment Quality**: Are comments helpful and not just restating what the code does?

### Code Review Communication

#### Providing Feedback
- **Be Constructive**: Focus on the code, not the person
- **Be Specific**: Provide clear, actionable feedback
- **Suggest Improvements**: Don't just point out problems, suggest solutions
- **Ask Questions**: If you don't understand something, ask for clarification
- **Acknowledge Good Work**: Recognize well-written code and good practices

#### Review Comments Categories
- **Must Fix**: Critical issues that must be addressed
- **Should Fix**: Important issues that should be addressed
- **Consider**: Suggestions for improvement
- **Question**: Requests for clarification
- **Praise**: Recognition of good work

#### Sample Review Comments
```
// Must Fix - Security Issue
This method is vulnerable to SQL injection. Please use parameterized queries.

// Should Fix - Performance
This loop could be optimized using LINQ. Consider: items.Where(x => x.IsActive).ToList()

// Consider - Code Quality
Consider extracting this logic into a separate method for better readability.

// Question - Clarification
What's the expected behavior when the input is null? Should we throw an exception or return a default value?

// Praise - Good Practice
Great use of dependency injection here! This makes the code much more testable.
```

### Review Process

1. **Self Review**: Always review your own code first
2. **Automated Checks**: Ensure all automated tests and lints pass
3. **Peer Review**: Have at least one other developer review the code
4. **Address Feedback**: Respond to all review comments
5. **Final Approval**: Obtain approval before merging

### Tools and Automation

- Use GitHub's built-in code review features
- Leverage automated checks (CI/CD, linting, testing)
- Consider using code analysis tools like SonarQube or CodeQL
- Use draft pull requests for work-in-progress reviews

## Copilot-Specific Guidelines

### Context Awareness
- When suggesting code, consider the existing project structure and patterns
- Maintain consistency with the established coding style
- Prefer solutions that align with .NET best practices

### Code Generation
- Generate code that includes appropriate error handling
- Include XML documentation comments for public APIs
- Suggest modern C# language features where appropriate
- Consider performance implications of generated code

### Refactoring Suggestions
- Identify opportunities to improve code quality
- Suggest design pattern implementations when beneficial
- Recommend breaking down large methods into smaller, focused ones
- Identify potential code duplication and suggest refactoring

## Resources

- [Microsoft C# Coding Conventions](https://docs.microsoft.com/en-us/dotnet/csharp/fundamentals/coding-style/coding-conventions)
- [.NET Design Guidelines](https://docs.microsoft.com/en-us/dotnet/standard/design-guidelines/)
- [Clean Code Principles](https://clean-code-developer.com/)
- [SOLID Principles](https://en.wikipedia.org/wiki/SOLID)

---

*This document should be updated as the project evolves and new patterns or requirements emerge.*