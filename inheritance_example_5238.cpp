#include <iostream>
#include <string>

// Base class
class Animal {
protected:
    std::string name;
    int age;

public:
    // Constructor
    Animal(const std::string& n, int a) : name(n), age(a) {
        std::cout << "Animal constructor called for " << name << std::endl;
    }

    // Virtual destructor
    virtual ~Animal() {
        std::cout << "Animal destructor called for " << name << std::endl;
    }

    // Virtual function
    virtual void makeSound() const {
        std::cout << name << " makes a sound." << std::endl;
    }

    // Regular function
    void eat() const {
        std::cout << name << " is eating." << std::endl;
    }

    // Getter functions
    std::string getName() const { return name; }
    int getAge() const { return age; }
};

// Derived class
class Dog : public Animal {
private:
    std::string breed;

public:
    // Constructor
    Dog(const std::string& n, int a, const std::string& b) : Animal(n, a), breed(b) {
        std::cout << "Dog constructor called for " << name << std::endl;
    }

    // Destructor
    ~Dog() {
        std::cout << "Dog destructor called for " << name << std::endl;
    }

    // Override the virtual function
    void makeSound() const override {
        std::cout << name << " barks: Woof! Woof!" << std::endl;
    }

    // Additional function specific to Dog
    void wagTail() const {
        std::cout << name << " wags tail." << std::endl;
    }

    // Getter for breed
    std::string getBreed() const { return breed; }
};

// Another derived class to demonstrate inheritance
class Cat : public Animal {
private:
    bool isIndoor;

public:
    // Constructor
    Cat(const std::string& n, int a, bool indoor) : Animal(n, a), isIndoor(indoor) {
        std::cout << "Cat constructor called for " << name << std::endl;
    }

    // Destructor
    ~Cat() {
        std::cout << "Cat destructor called for " << name << std::endl;
    }

    // Override the virtual function
    void makeSound() const override {
        std::cout << name << " meows: Meow! Meow!" << std::endl;
    }

    // Additional function specific to Cat
    void purr() const {
        std::cout << name << " purrs softly." << std::endl;
    }

    // Getter for isIndoor
    bool getIsIndoor() const { return isIndoor; }
};

// Example usage
int main() {
    std::cout << "Creating base class object:" << std::endl;
    Animal genericAnimal("Generic Animal", 5);
    genericAnimal.makeSound();
    genericAnimal.eat();

    std::cout << "\nCreating derived class objects:" << std::endl;
    Dog dog("Buddy", 3, "Golden Retriever");
    dog.makeSound();  // Calls overridden function
    dog.eat();        // Calls base class function
    dog.wagTail();    // Calls derived class function

    std::cout << "\n";
    Cat cat("Whiskers", 2, true);
    cat.makeSound();  // Calls overridden function
    cat.eat();        // Calls base class function
    cat.purr();       // Calls derived class function

    std::cout << "\nDemonstrating polymorphism:" << std::endl;
    Animal* animals[] = {&dog, &cat};
    for (int i = 0; i < 2; i++) {
        animals[i]->makeSound();  // Calls appropriate overridden function
    }

    return 0;
}