
import os
from pathlib import Path

import psycopg
from dotenv import load_dotenv


# 1. Locate the project root directory
PROJECT_ROOT = Path(__file__).resolve().parents[1]

# 2. Load environment variables from .env
load_dotenv(PROJECT_ROOT / ".env")


def connect_to_database():
    """Connect to the PostgreSQL database and retrieve documents."""

    try:
        # 3. Read database configuration
        db_config = {
            "dbname": os.getenv("DB_NAME"),
            "user": os.getenv("DB_USER"),
            "password": os.getenv("DB_PASSWORD"),
            "host": os.getenv("DB_HOST"),
            "port": os.getenv("DB_PORT"),
        }

        # 4. Check that all required settings exist
        missing = [
            key for key, value in db_config.items()
            if not value
        ]

        if missing:
            raise ValueError(
                f"Missing database configuration: {', '.join(missing)}"
            )

        # 5. Connect to PostgreSQL
        with psycopg.connect(**db_config) as connection:

            print("Successfully connected to PostgreSQL!\n")

            # 6. Create a cursor to execute SQL
            with connection.cursor() as cursor:

                # 7. Execute a query joining three tables
                cursor.execute("""
                    SELECT
                        d.id,
                        d.title,
                        u.name AS author,
                        c.name AS category
                    FROM documents AS d
                    INNER JOIN users AS u
                        ON d.user_id = u.id
                    INNER JOIN categories AS c
                        ON d.category_id = c.id
                    ORDER BY d.id
                    LIMIT %s;
                """, (10,))

                # 8. Retrieve query results
                documents = cursor.fetchall()

                # 9. Display the results
                print("TECHKNOWLEDGE HUB - DOCUMENTS")
                print("-" * 75)

                for document in documents:
                    doc_id, title, author, category = document

                    print(f"ID: {doc_id}")
                    print(f"Title: {title}")
                    print(f"Author: {author}")
                    print(f"Category: {category}")
                    print("-" * 75)

                print(f"Total documents displayed: {len(documents)}")

    except ValueError as error:
        print(f"Configuration error: {error}")

    except psycopg.Error as error:
        print(f"Database error: {error}")


if __name__ == "__main__":
    connect_to_database()
