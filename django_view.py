from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A sample Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered by Django view'
    }
    return render(request, 'sample_template.html', context)

# Alternative view example with additional logic
def another_view(request):
    """
    Another example view with more complex logic
    """
    # You can add database queries, form processing, etc. here
    data = {
        'page_title': 'My Django Page',
        'items': ['Item 1', 'Item 2', 'Item 3'],
        'user_authenticated': request.user.is_authenticated if hasattr(request, 'user') else False
    }
    
    return render(request, 'another_template.html', data)