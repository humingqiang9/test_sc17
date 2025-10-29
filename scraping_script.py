#!/usr/bin/env python3
"""
Web scraping script to extract page titles from URLs
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def get_page_title(url):
    """
    Fetch the title of a webpage
    
    Args:
        url (str): The URL to fetch the title from
    
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Add protocol if missing
        if not url.startswith(('http://', 'https://')):
            url = 'https://' + url
        
        response = requests.get(url, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.content, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
    
    except requests.RequestException as e:
        return f"Error fetching URL: {str(e)}"
    except Exception as e:
        return f"Error parsing page: {str(e)}"

def generate_random_filename():
    """
    Generate a random Python filename
    
    Returns:
        str: A random filename ending with .py
    """
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"scraped_titles_{random_chars}.py"

def main():
    """
    Main function to demonstrate the scraping functionality
    """
    print("Web Page Title Scraper")
    print("-" * 20)
    
    # Example URLs - you can modify these
    urls = [
        "https://www.python.org",
        "https://www.wikipedia.org",
        "https://www.github.com"
    ]
    
    titles = {}
    
    for url in urls:
        print(f"Fetching title for: {url}")
        title = get_page_title(url)
        titles[url] = title
        print(f"Title: {title}\n")
    
    # Save results to a file with random name
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write("# Scraped Page Titles\n")
        f.write("titles = {\n")
        for url, title in titles.items():
            f.write(f"    '{url}': '{title}',\n")
        f.write("}\n")
    
    print(f"Results saved to: {random_filename}")

if __name__ == "__main__":
    main()