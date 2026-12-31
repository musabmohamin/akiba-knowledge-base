
from django.urls import path
from . import views

urlpatterns = [
    path(
        "unoptimized/",
        views.unoptimized_documents,
        name="unoptimized-documents"
    ),
    path(
        "optimized/",
        views.optimized_documents,
        name="optimized-documents"
    ),
]
