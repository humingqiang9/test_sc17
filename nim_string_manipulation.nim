import std/strutils
import std/random
import std/os

# Function to format a full name
proc formatFullName(firstName, lastName: string): string =
  result = firstName.capitalizeAscii & " " & lastName.capitalizeAscii

# Function to generate a random filename
proc generateRandomFilename(): string =
  let randomNum = rand(100000..999999)
  result = "formatted_name_" & $randomNum & ".txt"

# Main program
let firstName = "john"
let lastName = "doe"
let formattedName = formatFullName(firstName, lastName)

let filename = generateRandomFilename()
writeFile(filename, formattedName)

echo "Nombre formateado: ", formattedName
echo "Guardado en: ", filename