from django.shortcuts import render
from django.http import HttpResponse

def home_view(request):
    """
    A Django view that renders a home template
    """
    context = {
        'page_title': 'Home Page',
        'welcome_message': 'Welcome to our website!',
        'features': ['Fast', 'Secure', 'Reliable']
    }
    
    return render(request, 'home.html', context)

def about_view(request):
    """
    A Django view that renders an about template
    """
    context = {
        'about_title': 'About Us',
        'about_content': 'Learn more about our company'
    }
    
    return render(request, 'about.html', context)