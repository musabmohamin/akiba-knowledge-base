# Task 7 — Django Query Optimization

## 1. Objective

The objective of this task was to identify the N+1 query problem in a Django view, optimize access to related model data, and compare the number of SQL queries before and after optimization.

## 2. Models and relationships

The `Document` model accesses three related models/relations:

- `author`: a `ForeignKey` relationship.
- `category`: a nullable `ForeignKey` relationship.
- `tags`: a `ManyToManyField` relationship.

The test retrieved up to 100 documents and accessed each document's author, category, and tags.

## 3. Unoptimized implementation

The unoptimized view retrieves documents and then accesses related data inside a loop:

```python
documents = Document.objects.all()[:100]

for document in documents:
    author = document.author.username
    category = document.category.name if document.category else None
    tags = [tag.name for tag in document.tags.all()]
```

Because related objects were not loaded in advance, Django performed additional database queries while accessing the relations.

### Measured result

**301 SQL queries** were recorded for the test.

The expected breakdown for the seeded test data was:

| Operation | Queries |
|---|---:|
| Retrieve the 100 documents | 1 |
| Retrieve authors for the documents | 100 |
| Retrieve categories for the documents | 100 |
| Retrieve tags for the documents | 100 |
| **Total** | **301** |

This is an example of the N+1 query problem: the initial query retrieves the documents, and further queries are made for related data as each document is processed.

## 4. Optimized implementation

The optimized queryset uses `select_related()` for the two foreign-key relationships and `prefetch_related()` for the many-to-many relationship:

```python
documents = (
    Document.objects
    .select_related("author", "category")
    .prefetch_related("tags")[:100]
)
```

The remaining loop can access the related values in the same way:

```python
for document in documents:
    author = document.author.username
    category = document.category.name if document.category else None
    tags = [tag.name for tag in document.tags.all()]
```

### Why these methods were used

- `select_related("author", "category")` uses SQL joins to retrieve the document, author, and category data together. It is suitable for single-valued relationships such as `ForeignKey`.
- `prefetch_related("tags")` retrieves the tags for the selected documents separately and associates them in Python. It is suitable for many-to-many relationships.

### Measured result

**2 SQL queries** were recorded for the optimized test.

## 5. Results comparison

| Implementation | SQL queries |
|---|---:|
| Unoptimized | 301 |
| Optimized | 2 |
| Queries avoided | 299 |

Percentage reduction:

\[
\frac{301 - 2}{301} \times 100 \approx 99.34\%
\]

The optimized test used approximately **99.34% fewer SQL queries** than the unoptimized test.

## 6. Conclusion

The experiment demonstrated how accessing related objects repeatedly inside a loop can cause the N+1 query problem. The unoptimized implementation executed 301 SQL queries. By applying `select_related()` to the `author` and `category` foreign keys and `prefetch_related()` to the `tags` many-to-many relationship, the optimized implementation reduced the query count to 2.

This comparison shows that choosing the appropriate Django ORM optimization method can substantially reduce database round trips when retrieving related data.

## 7. Evidence

The screenshots are embedded below and are also included in the `evidence/` folder.

### 7.1 Unoptimized query measurement — 301 queries

![Django Shell showing the unoptimized query count of 301](evidence/unoptimized-query-count-301.webp)

The final valid measurement in this screenshot is `Total SQL queries: 301`. Earlier indentation errors and an initial zero-query measurement are also visible above it.

### 7.2 Optimized query measurement — 2 queries

![Django Shell showing the optimized query count of 2](evidence/optimized-query-count-2.webp)

The screenshot shows `Optimized SQL queries: 2` after applying `select_related()` and `prefetch_related()`.
