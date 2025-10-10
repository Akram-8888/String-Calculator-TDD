# String Calculator – TDD Kata (Incubyte Assessment)

This project is a solution to the **String Calculator TDD Kata** as part of the Incubyte recruitment process. The goal is to demonstrate **Test-Driven Development (TDD)** practices, software craftsmanship, and clean code design using **Ruby** and **RSpec**.

---

## 🧪 Features Implemented

| Feature | Description |
|--------|-------------|
| ✅ Empty string returns `0` | `"\""` → `0` |
| ✅ Single number returns value | `"1"` → `1` |
| ✅ Two numbers return sum | `"1,2"` → `3` |
| ✅ Any number of comma-separated values | `"1,2,3,4"` → `10` |
| ✅ Support for newlines as delimiters | `"1\n2,3"` → `6` |
| ✅ Support for custom single-character delimiters | `"//;\n1;2"` → `3` |
| ✅ Negative numbers raise an error | `"1,-2"` → `Error: negative numbers not allowed: -2` |
| ✅ Multiple negative numbers included in error | `"1,-2,-3"` → `Error: negative numbers not allowed: -2,-3` |

---

## 📁 Project Structure

```text
String-Calculator-TDD/
├── lib/
│   └── string_calculator.rb         # Core logic
├── spec/
│   └── string_calculator_spec.rb    # RSpec tests
├── .rspec
├── Gemfile
├── README.md
└── .gitignore
```

##  Getting Started

### 1. Clone the repository
```bash
git clone https://github.com/Akram-8888/String-Calculator-TDD.git
cd String-Calculator-TDD

2. Install dependencies
bundle install

3. Run the tests
rspec
You should see all tests passing, indicating that the calculator behaves as expected.


🧪 Running in IRB
You can try it interactively like this:

irb -r './lib/string_calculator.rb'
calc = StringCalculator.new
calc.add("1,2")       # => 3
calc.add("//;\n1;2")  # => 3
calc.add("1\n2,3")    # => 6
calc.add("//[***]\n1***2***3") # => 6

📌 TDD Commit History
Each step of the TDD cycle (Red → Green ) is committed separately to show the evolution of the implementation.
Example commit messages:
Red: failing test for empty input
Green: return 0 for empty string

📬 Submission Notes
This project is developed with clarity, TDD discipline, and clean code principles in mind — as expected by Incubyte for the role of Software Craftsperson.

🛠️ Tech Stack
Ruby 3.3.5
RAILS 8.0.3
