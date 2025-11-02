# Makefile for C++ project
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
TARGET = main
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)

# Default target
all: build

# Build target
build: $(TARGET)
	@echo "Build completed successfully!"

$(TARGET): $(OBJECTS)
	$(CXX) $(CXXFLAGS) -o $@ $^

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
test:
	@echo "Running tests..."
	@if [ -f test_runner ]; then \
		./test_runner; \
	else \
		echo "No test runner found. To run tests, compile your test files and name the executable 'test_runner'"; \
	fi

# Clean target
clean:
	@echo "Cleaning build files..."
	rm -f $(OBJECTS) $(TARGET) test_runner
	@echo "Clean completed!"

# Help target
help:
	@echo "Available targets:"
	@echo "  build - Compile the project"
	@echo "  test  - Run tests"
	@echo "  clean - Remove build artifacts"
	@echo "  all   - Build the project (default)"
	@echo "  help  - Show this help message"

.PHONY: all build test clean help