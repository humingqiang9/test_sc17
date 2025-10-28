// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
  if (!Array.isArray(arr)) {
    throw new Error('Input must be an array');
  }
  
  return arr.filter(num => {
    // Check if the element is a number and is even
    return typeof num === 'number' && Number.isInteger(num) && num % 2 === 0;
  });
}

// Function to generate a random filename
function generateRandomFilename(extension = '.txt') {
  const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
  let result = '';
  const maxLength = 10;
  
  for (let i = 0; i < maxLength; i++) {
    result += characters.charAt(Math.floor(Math.random() * characters.length));
  }
  
  return result + extension;
}

// Function to save array to a randomly named file
function saveEvenNumbersToFile(inputArray, fileExtension = '.txt') {
  try {
    const evenNumbers = filterEvenNumbers(inputArray);
    const randomFilename = generateRandomFilename(fileExtension);
    
    // Convert the array to a string for saving
    const dataToSave = 'Filtered Even Numbers:\n' + evenNumbers.join(', ');
    
    // Using Node.js file system to write the file
    const fs = require('fs');
    fs.writeFileSync(randomFilename, dataToSave);
    
    console.log(`Even numbers saved to file: ${randomFilename}`);
    return randomFilename;
  } catch (error) {
    console.error('Error saving to file:', error);
    throw error;
  }
}

// Example usage
const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
console.log('Original array:', testArray);
console.log('Even numbers:', filterEvenNumbers(testArray));

// Save to a randomly named file
saveEvenNumbersToFile(testArray, '.txt');