#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
import time

def scrape_page_title(url):
    """
    Scrape the title from a given webpage URL.
    
    Args:
        url (str): The URL of the webpage to scrape
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Add headers to avoid being blocked by some websites
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        # Send GET request to the URL
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            # Extract and return the title text
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {str(e)}"
    except Exception as e:
        return f"Error parsing page: {str(e)}"

def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs.
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        dict: Dictionary mapping URLs to their titles
    """
    results = {}
    
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
        print(f"Title: {title}")
        
        # Be respectful and add a small delay between requests
        time.sleep(1)
    
    return results

def save_results_to_file(results, filename="scraped_titles.txt"):
    """
    Save the scraped titles to a text file.
    
    Args:
        results (dict): Dictionary of URL-title pairs
        filename (str): Name of the file to save results
    """
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("Scraped Page Titles\n")
        f.write("=" * 50 + "\n\n")
        
        for url, title in results.items():
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 50 + "\n")
    
    print(f"Results saved to {filename}")

def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test page
        "https://example.com",       # Example domain
        "https://httpbin.org/robots.txt"  # This will likely not have a title
    ]
    
    print("Starting web scraping for page titles...\n")
    
    # Scrape titles from the example URLs
    results = scrape_multiple_pages(urls)
    
    # Save results to a file
    save_results_to_file(results)
    
    print("\nScraping completed!")

if __name__ == "__main__":
    main()