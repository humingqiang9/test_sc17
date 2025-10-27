from django.shortcuts import render
from django.http import HttpResponse


def my_template_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'title': 'My Page',
        'content': 'Welcome to my Django page!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'my_template.html', context)


# Alternative view with more complex logic
def dynamic_content_view(request):
    """
    A Django view that renders a template with dynamic content.
    """
    import datetime
    
    context = {
        'current_time': datetime.datetime.now(),
        'user': request.user if request.user.is_authenticated else 'Guest',
        'page_title': 'Dynamic Content Page'
    }
    
    return render(request, 'dynamic_template.html', context)