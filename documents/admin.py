from django.contrib import admin

# Register your models here.

from django.contrib import admin
from .models import Category, Tag, Document


# Category Admin
@admin.register(Category)
class CategoryAdmin(admin.ModelAdmin):
    list_display = ("name",)


# Tag Admin
@admin.register(Tag)
class TagAdmin(admin.ModelAdmin):
    list_display = ("name",)


# Document Admin
@admin.register(Document)
class DocumentAdmin(admin.ModelAdmin):

    # Columns displayed in the document list
    list_display = (
        "title",
        "category",
        "created_at",
        "updated_at",
    )

    # Filters displayed on the right sidebar
    list_filter = (
        "category",
        "created_at",
        "updated_at",
    )

    # Fields used by the search box
    search_fields = (
        "title",
        "description",
    )

    # Default ordering: newest documents first
    ordering = ("-created_at",)
