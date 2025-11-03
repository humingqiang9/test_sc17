// Function to filter even numbers from an array and save to a random named file
function filterEvenNumbersAndSave(arr) {
    // Filter even numbers from the input array
    const evenNumbers = arr.filter(num => num % 2 === 0);
    
    // Generate a random filename
    const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
    
    // Convert the array to JSON string
    const jsonString = JSON.stringify(evenNumbers, null, 2);
    
    // Write to file using Node.js fs module
    const fs = require('fs');
    fs.writeFileSync(randomFileName, jsonString);
    
    console.log(`Even numbers filtered and saved to ${randomFileName}`);
    console.log('Even numbers:', evenNumbers);
    
    return { evenNumbers, fileName: randomFileName };
}

// Example usage:
// const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
// filterEvenNumbersAndSave(numbers);

// Export the function for use in other files
module.exports = { filterEvenNumbersAndSave };