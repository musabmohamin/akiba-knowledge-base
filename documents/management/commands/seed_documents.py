
from django.core.management.base import BaseCommand, CommandError
from django.contrib.auth import get_user_model
from django.db import transaction

from documents.models import Category, Tag, Document


class Command(BaseCommand):
    help = "Generate sample categories, tags, and documents"

    @transaction.atomic
    def handle(self, *args, **options):

        # 1. Retrieve existing authors
        User = get_user_model()
        authors = list(User.objects.order_by("pk")[:5])

        if not authors:
            raise CommandError(
                "No users found. Create at least one user first."
            )

        self.stdout.write(
            f"Using {len(authors)} existing author(s)."
        )

        # 2. Create 5 categories
        category_names = [
            "Backend Development",
            "Frontend Development",
            "Database Systems",
            "Programming",
            "Software Engineering",
        ]

        categories = []

        for name in category_names:
            category, created = Category.objects.get_or_create(
                name=name,
                defaults={
                    "description": f"Articles about {name}"
                }
            )
            categories.append(category)

        self.stdout.write("Categories created or retrieved.")

        # 3. Create 10 tags
        tag_names = [
            "Python",
            "Django",
            "JavaScript",
            "HTML",
            "CSS",
            "PostgreSQL",
            "API",
            "Security",
            "Testing",
            "Git",
        ]

        tags = []

        for name in tag_names:
            tag, created = Tag.objects.get_or_create(name=name)
            tags.append(tag)

        self.stdout.write("Tags created or retrieved.")

        # 4. Generate 1,000 documents
        created_count = 0
        existing_count = 0

        for number in range(1, 1001):

            slug = f"seeded-document-{number:04d}"

            document, created = Document.objects.get_or_create(
                slug=slug,
                defaults={
                    "title": f"Learning Topic {number}",
                    "body": (
                        f"This is sample document number {number}. "
                        "It contains learning material about "
                        "programming and software development."
                    ),
                    "author": authors[(number - 1) % len(authors)],
                    "category": categories[
                        (number - 1) % len(categories)
                    ],
                    "is_published": number % 2 == 0,
                    "views": number * 10,
                }
            )

            if created:
                # Assign two tags to each new document
                first_tag = tags[(number - 1) % len(tags)]
                second_tag = tags[number % len(tags)]

                document.tags.add(first_tag, second_tag)

                created_count += 1
            else:
                existing_count += 1

        # 5. Display results
        self.stdout.write(
            self.style.SUCCESS(
                f"Successfully created {created_count} documents!"
            )
        )

        self.stdout.write(
            f"Existing documents skipped: {existing_count}"
        )

        self.stdout.write(
            f"Total categories: {Category.objects.count()}"
        )

        self.stdout.write(
            f"Total tags: {Tag.objects.count()}"
        )
