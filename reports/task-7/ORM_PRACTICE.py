
# ============================================================
# TASK 6: DJANGO ORM PRACTICE
# QUESTIONS + ANSWERS + EXPLANATIONS
# Project: Akiba Knowledge Base
# ============================================================

import os
import django

os.environ.setdefault("DJANGO_SETTINGS_MODULE", "config.settings")
django.setup()

from django.db.models import Q, F, Count, Avg
from documents.models import Document, Category


# ============================================================
# BASIC ORM REQUIREMENTS
# ============================================================

# QUESTION 1:
# Retrieve all documents.

# ANSWER:
all_documents = Document.objects.all()

# EXPLANATION:
# all() retrieves every document from the database.


# ------------------------------------------------------------

# QUESTION 2:
# Retrieve only published documents.

# ANSWER:
published_documents = Document.objects.filter(is_published=True)

# EXPLANATION:
# filter() retrieves documents that match the condition.
# True means the document is published.


# ------------------------------------------------------------

# QUESTION 3:
# Retrieve unpublished documents.

# ANSWER:
unpublished_documents = Document.objects.filter(is_published=False)

# EXPLANATION:
# False means the document has not been published.


# ------------------------------------------------------------

# QUESTION 4:
# Find documents containing the word "Django" in their title.

# ANSWER:
django_documents = Document.objects.filter(
    title__icontains="Django"
)

# EXPLANATION:
# icontains performs a case-insensitive search.
# It matches Django, django, DJANGO, etc.


# ------------------------------------------------------------

# QUESTION 5:
# Retrieve the latest 10 documents.

# ANSWER:
latest_documents = Document.objects.order_by("-created_at")[:10]

# EXPLANATION:
# The minus sign means descending order.
# [:10] limits the results to 10 documents.


# ------------------------------------------------------------

# QUESTION 6:
# Find documents with more than 100 views.

# ANSWER:
popular_documents = Document.objects.filter(views__gt=100)

# EXPLANATION:
# __gt means greater than.
# It retrieves documents with views above 100.


# ------------------------------------------------------------

# QUESTION 7:
# Retrieve documents belonging to a specific category.
# Example: Backend Development.

# ANSWER:
backend_documents = Document.objects.filter(
    category__name="Backend Development"
)

# EXPLANATION:
# category__name follows the relationship
# from Document to Category and checks its name.


# ------------------------------------------------------------

# QUESTION 8:
# Find documents with zero views.

# ANSWER:
unviewed_documents = Document.objects.filter(views=0)

# EXPLANATION:
# Retrieves documents whose views field equals zero.


# ------------------------------------------------------------

# QUESTION 9:
# Count all published documents.

# ANSWER:
published_count = Document.objects.filter(
    is_published=True
).count()

# EXPLANATION:
# filter() selects published documents.
# count() returns the number of matching documents.


# ------------------------------------------------------------

# QUESTION 10:
# Retrieve categories containing more than 5 documents.

# ANSWER:
categories_with_many_documents = Category.objects.annotate(
    document_count=Count("documents")
).filter(document_count__gt=5)

# EXPLANATION:
# annotate() calculates a value for each category.
# Count("documents") counts related documents.
# filter() keeps categories with more than 5 documents.


# ============================================================
# ADVANCED ORM REQUIREMENTS
# ============================================================

# QUESTION 11:
# Use Q objects to search titles OR document bodies.
# Find documents where the title contains "Django"
# OR the body contains "Django".

# ANSWER:
django_search = Document.objects.filter(
    Q(title__icontains="Django") |
    Q(body__icontains="Django")
)

# EXPLANATION:
# Q() allows complex conditions.
# | means OR.
# & means AND.
# ~ means NOT.


# ------------------------------------------------------------

# QUESTION 12:
# Use F objects to increment document views safely.
# Increase views of document with ID 1 by 1.

# ANSWER:
Document.objects.filter(pk=1).update(
    views=F("views") + 1
)

# EXPLANATION:
# F("views") references the existing database value.
# The database adds 1 directly to that value.
# This helps prevent lost updates during concurrent requests.
# WARNING: This query modifies the database.


# ------------------------------------------------------------

# QUESTION 13:
# Use aggregate() to calculate:
# - Total number of documents
# - Average number of views

# ANSWER:
document_statistics = Document.objects.aggregate(
    total_documents=Count("id"),
    average_views=Avg("views")
)

# EXPLANATION:
# aggregate() returns one summary dictionary.
# Count() calculates the total number of documents.
# Avg() calculates the average views.


# ------------------------------------------------------------

# QUESTION 14:
# Use annotate() to count documents in each category.

# ANSWER:
category_statistics = Category.objects.annotate(
    document_count=Count("documents")
)

# EXPLANATION:
# annotate() adds a calculated value to every category.
# Each category receives its own document_count.


# ============================================================
# END OF TASK 6
# ============================================================
