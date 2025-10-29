# Makefile for C++ project
# Randomly named Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -g

# Directories
SRCDIR = src
OBJDIR = obj
BINDIR = bin

# Source files (assuming they are in src directory)
SOURCES = $(wildcard $(SRCDIR)/*.cpp)
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(OBJDIR)/%.o)
TARGET = $(BINDIR)/main

# Test files
TEST_SOURCES = $(wildcard $(SRCDIR)/*_test.cpp)
TEST_TARGET = $(BINDIR)/test

.PHONY: all build test clean

# Default target
all: build

# Build target
build: $(TARGET)

# Link the executable
$(TARGET): $(OBJECTS) | $(BINDIR)
	$(CXX) $(OBJECTS) -o $@

# Compile source files
$(OBJDIR)/%.o: $(SRCDIR)/%.cpp | $(OBJDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Create directories
$(OBJDIR) $(BINDIR):
	mkdir -p $@

# Test target
test: $(TEST_TARGET)
	./$(TEST_TARGET)

# Build test executable
$(TEST_TARGET): $(filter-out $(OBJDIR)/main.o, $(OBJECTS)) $(TEST_SOURCES:$(SRCDIR)/%.cpp=$(OBJDIR)/%_test.o) | $(BINDIR)
	$(CXX) $(CXXFLAGS) $^ -o $@ 

# Clean target
clean:
	rm -rf $(OBJDIR) $(BINDIR)

# Run with valgrind (if available)
.PHONY: valgrind
valgrind: build
	valgrind --leak-check=full --show-leak-kinds=all ./$(TARGET)

# Install dependencies (example)
.PHONY: install-deps
install-deps:
	sudo apt-get install build-essential