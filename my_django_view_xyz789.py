from django.shortcuts import render
from django.http import HttpResponse

def my_template_view(request):
    """
    A Django view that renders a template with dynamic content
    """
    # Sample context data to pass to the template
    context = {
        'page_title': 'Welcome to My Site',
        'welcome_message': 'This is a Django view rendering a template!',
        'user_count': 1250,
        'features': [
            'User Authentication',
            'Data Management',
            'Responsive Design'
        ]
    }
    
    # Render the template with the context data
    return render(request, 'my_template.html', context)

def about_view(request):
    """
    Another example view for an about page
    """
    context = {
        'title': 'About Us',
        'content': 'This is the about page rendered by a Django view.'
    }
    
    return render(request, 'about.html', context)