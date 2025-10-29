#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys


def scrape_page_title(url):
    """
    Scrape the title of a webpage.
    
    Args:
        url (str): The URL to scrape
    
    Returns:
        str: The title of the webpage
    """
    try:
        # Add http:// if no protocol is specified
        if not url.startswith(('http://', 'https://')):
            url = 'http://' + url
            
        # Make a request to the webpage
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.RequestException as e:
        return f"Error fetching the page: {str(e)}"
    except Exception as e:
        return f"An error occurred: {str(e)}"


def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs.
    
    Args:
        urls (list): List of URLs to scrape
    
    Returns:
        dict: Dictionary with URL as key and title as value
    """
    results = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
        print(f"Title: {title}\n")
    
    return results


if __name__ == "__main__":
    # Example usage
    if len(sys.argv) > 1:
        # If URLs are provided as command line arguments
        urls = sys.argv[1:]
    else:
        # Default example URLs
        urls = [
            "https://httpbin.org/html",
            "https://example.com",
            "https://httpbin.org/json"
        ]
    
    print("Starting web scraping for page titles...\n")
    results = scrape_multiple_pages(urls)
    
    print("Scraping completed!")
    print("Summary:")
    for url, title in results.items():
        print(f"- {url}: {title}")