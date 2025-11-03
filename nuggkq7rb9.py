from django.shortcuts import render
from django.http import HttpResponse

def home_view(request):
    """
    A simple Django view that renders a template.
    """
    context = {
        'title': 'Welcome to Our Site',
        'message': 'This is a Django view rendering a template!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'home.html', context)

def about_view(request):
    """
    Another Django view example.
    """
    context = {
        'page_title': 'About Us',
        'about_content': 'This is the about page rendered by a Django view.'
    }
    return render(request, 'about.html', context)

# Example of a view with additional logic
def dynamic_view(request, template_name='dynamic.html'):
    """
    A more dynamic view that could accept parameters.
    """
    import datetime
    context = {
        'current_time': datetime.datetime.now(),
        'user': request.user if request.user.is_authenticated else None,
        'request_path': request.path
    }
    return render(request, template_name, context)