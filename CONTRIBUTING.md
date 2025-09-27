# Contributing to Delta Lake Tables

Thank you for your interest in contributing to the Delta Lake Tables project! This document provides guidelines for contributing to this repository.

## 🎯 How to Contribute

### Types of Contributions

We welcome several types of contributions:

1. **SQL Scripts and Examples**
   - New Delta Lake operations
   - Performance optimization examples
   - Advanced use cases
   - Edge case handling

2. **Documentation**
   - Improving existing documentation
   - Adding new guides and tutorials
   - Fixing typos and errors
   - Translating documentation

3. **Configuration and Tools**
   - Databricks configuration improvements
   - New utility scripts
   - CI/CD pipeline enhancements

4. **Bug Reports and Issues**
   - Reporting problems with existing scripts
   - Suggesting improvements
   - Feature requests

## 🚀 Getting Started

### Prerequisites

1. **Fork the repository** on GitHub
2. **Clone your fork** locally:
   ```bash
   git clone https://github.com/your-username/DeltaLakeTables.git
   cd DeltaLakeTables
   ```
3. **Set up the upstream remote**:
   ```bash
   git remote add upstream https://github.com/original-owner/DeltaLakeTables.git
   ```

### Development Environment

1. **Databricks Workspace**
   - Community Edition or paid workspace
   - Cluster with Delta Lake support

2. **Local Development (Optional)**
   ```bash
   # Create virtual environment
   python -m venv venv
   source venv/bin/activate  # Windows: venv\Scripts\activate
   
   # Install dependencies
   pip install -r requirements.txt
   ```

## 📝 Contribution Process

### 1. Create a Branch

```bash
git checkout -b feature/your-feature-name
# or
git checkout -b fix/issue-description
```

### 2. Make Your Changes

#### For SQL Scripts:
- Add appropriate comments and documentation
- Follow existing naming conventions
- Include example data if needed
- Test your scripts in Databricks

#### For Documentation:
- Use clear, concise language
- Include code examples where appropriate
- Follow the existing structure
- Ensure proper markdown formatting

### 3. Test Your Changes

Before submitting:

1. **Test SQL scripts** in a Databricks environment
2. **Verify documentation** renders correctly
3. **Check for typos** and formatting issues
4. **Ensure examples work** as described

### 4. Commit Your Changes

Follow conventional commit format:

```bash
git add .
git commit -m "feat: add time travel comparison examples"
# or
git commit -m "docs: improve setup guide clarity"
# or
git commit -m "fix: correct SQL syntax in optimization script"
```

**Commit Types:**
- `feat`: New feature or functionality
- `fix`: Bug fix
- `docs`: Documentation changes
- `refactor`: Code refactoring
- `test`: Adding or updating tests
- `chore`: Maintenance tasks

### 5. Push and Create Pull Request

```bash
git push origin feature/your-feature-name
```

Then create a Pull Request on GitHub with:
- **Clear title** describing the change
- **Detailed description** of what was added/changed
- **Testing notes** if applicable
- **Screenshots** for documentation changes

## 📋 Guidelines

### SQL Script Guidelines

1. **Structure and Organization**
   ```sql
   -- Databricks notebook source
   -- =============================================================================
   -- Script Title and Description
   -- =============================================================================
   -- Author: Your Name
   -- Created: YYYY-MM-DD
   -- Purpose: Brief description of what this script demonstrates
   -- =============================================================================
   
   USE deltalaketables;
   
   -- COMMAND ----------
   
   -- Clear comments explaining each section
   SELECT * FROM sales_info LIMIT 10;
   ```

2. **Best Practices**
   - Include meaningful comments
   - Use consistent formatting
   - Add error handling where appropriate
   - Provide expected outputs in comments
   - Use meaningful variable/table names

3. **File Naming**
   - Use descriptive names: `advanced_merge_operations.sql`
   - Follow existing patterns in each directory
   - Use lowercase with underscores

### Documentation Guidelines

1. **Markdown Standards**
   - Use proper heading hierarchy (##, ###)
   - Include code blocks with language specification
   - Add table of contents for long documents
   - Use bullet points and numbered lists appropriately

2. **Content Standards**
   - Write for beginners and experts
   - Include practical examples
   - Explain the "why" not just the "how"
   - Keep language clear and concise

### Code Review Process

1. **Automated Checks**
   - All PRs run basic validation
   - Documentation builds must pass
   - Basic SQL syntax validation

2. **Human Review**
   - At least one maintainer review required
   - Focus on clarity, correctness, and usefulness
   - Constructive feedback provided

## 🏷️ Project Structure

When adding new content, follow this structure:

```
DeltaLakeTables/
├── sql/
│   ├── setup/          # Table creation and setup scripts
│   ├── operations/     # Core Delta Lake operations
│   └── examples/       # Sample data and example usage
├── docs/              # Documentation files
├── config/            # Configuration files
└── tests/             # Test scripts (future)
```

## 🐛 Reporting Issues

When reporting bugs or issues:

1. **Use the issue template**
2. **Include reproduction steps**
3. **Provide error messages**
4. **Specify environment details** (Databricks runtime, etc.)
5. **Add relevant screenshots**

Example issue title: `SQL Error in optimization.sql when running Z-order command`

## 💡 Feature Requests

For new features or enhancements:

1. **Check existing issues** first
2. **Explain the use case** clearly
3. **Provide examples** if possible
4. **Consider implementation** complexity

## 🔍 Review Criteria

Pull requests are evaluated on:

### Technical Quality
- Scripts run without errors
- Code follows established patterns
- Appropriate error handling

### Documentation Quality
- Clear explanations
- Accurate information
- Proper formatting

### Educational Value
- Teaches Delta Lake concepts effectively
- Provides practical examples
- Addresses real-world scenarios

### Completeness
- Includes necessary comments
- Has appropriate test cases
- Updates related documentation

## 🤝 Community Guidelines

### Be Respectful
- Use inclusive language
- Respect different skill levels
- Provide constructive feedback
- Help newcomers learn

### Be Collaborative
- Discuss major changes before implementation
- Ask questions if unclear
- Share knowledge and expertise
- Credit others' work appropriately

## 📞 Getting Help

If you need help contributing:

1. **Check existing documentation** first
2. **Search closed issues** for similar problems
3. **Open a discussion** for questions
4. **Join community channels** if available

## 🎉 Recognition

Contributors are recognized through:

- GitHub contributor graphs
- Acknowledgment in release notes
- Credit in documentation
- Community appreciation

## 📄 License

By contributing, you agree that your contributions will be licensed under the same license as the project (MIT License).

---

**Thank you for helping make Delta Lake Tables better for everyone!** 🚀
