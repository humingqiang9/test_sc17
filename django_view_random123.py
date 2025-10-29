from django.shortcuts import render
from django.http import HttpResponse

def contact_view(request):
    """
    A Django view that renders a contact template
    """
    context = {
        'contact_title': 'Contact Us',
        'contact_info': 'Get in touch with our team',
        'email': 'contact@example.com'
    }
    
    return render(request, 'contact.html', context)

def products_view(request):
    """
    A Django view that renders a products template
    """
    products = [
        {'name': 'Product 1', 'price': 19.99},
        {'name': 'Product 2', 'price': 29.99},
        {'name': 'Product 3', 'price': 39.99}
    ]
    
    context = {
        'products_title': 'Our Products',
        'products_list': products
    }
    
    return render(request, 'products.html', context)