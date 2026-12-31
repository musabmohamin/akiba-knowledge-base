from django.shortcuts import render

# Create your views here.

from django.http import JsonResponse
from .models import Document


def unoptimized_documents(request):
    # Retrieve up to 100 documents
    documents = Document.objects.all()[:100]

    results = []

    # Access related information for each document
    for document in documents:
        results.append({
            "title": document.title,
            "author": document.author.username,
            "category": (
                document.category.name
                if document.category else None
            ),
            "tags": [
                tag.name for tag in document.tags.all()
            ],
        })

    return JsonResponse({"documents": results})
def optimized_documents(request):
    documents = (
        Document.objects
        .select_related("author", "category")
        .prefetch_related("tags")[:100]
    )

    results = []

    for document in documents:
        results.append({
            "title": document.title,
            "author": document.author.username,
            "category": (
                document.category.name
                if document.category else None
            ),
            "tags": [
                tag.name for tag in document.tags.all()
            ],
        })

    return JsonResponse({"documents": results})
