
-- =====================================================
-- TECH KNOWLEDGE HUB
-- Task 4: Seed Data
-- =====================================================

-- 1. USERS
-- These are fictional contributors for development data.
-- Password values are placeholders, not real authentication hashes.

INSERT INTO users (name, email, password_hash)
VALUES
    ('Alex Morgan', 'alex@example.com', 'seed-only-placeholder-1'),
    ('Sarah Johnson', 'sarah@example.com', 'seed-only-placeholder-2'),
    ('David Kim', 'david@example.com', 'seed-only-placeholder-3'),
    ('Michael Chen', 'michael@example.com', 'seed-only-placeholder-4'),
    ('Emma Wilson', 'emma@example.com', 'seed-only-placeholder-5')
ON CONFLICT (email) DO NOTHING;


-- 2. CATEGORIES

INSERT INTO categories (name, description)
VALUES
    ('Programming Fundamentals',
     'Core programming concepts, Python, C, data structures and algorithms.'),

    ('Software Engineering',
     'Software development practices, object-oriented programming, Git and testing.'),

    ('Backend Development',
     'Server-side programming, APIs, HTTP and backend frameworks.'),

    ('Database Engineering',
     'Relational databases, PostgreSQL, SQL and database design.'),

    ('Embedded Systems & Firmware',
     'Microcontrollers, Embedded C, firmware development and register-level programming.'),

    ('Electronics & PCB Design',
     'Electronic components, circuit design and printed circuit board development.'),

    ('IoT & Communication',
     'UART, SPI, I2C, networking and Internet of Things systems.'),

    ('Simulation & Testing',
     'Proteus simulation, debugging, testing and verification.')
ON CONFLICT (name) DO NOTHING;


-- 3. TAGS

INSERT INTO tags (name)
VALUES
    ('Python'),
    ('C Programming'),
    ('Embedded C'),
    ('OOP'),
    ('DSA'),
    ('Git'),
    ('PostgreSQL'),
    ('SQL'),
    ('REST API'),
    ('HTTP'),
    ('Django'),
    ('ATmega328P'),
    ('AVR'),
    ('GPIO'),
    ('UART'),
    ('I2C'),
    ('SPI'),
    ('Proteus')
ON CONFLICT (name) DO NOTHING;


-- 4. DOCUMENTS
-- Authors and categories are identified by their unique names.
-- This avoids depending on automatically generated database IDs.

INSERT INTO documents (title, content, user_id, category_id)
SELECT
    v.title,
    v.content,
    u.id,
    c.id
FROM (
    VALUES

    (
        'Introduction to Python Programming',
        'An introduction to Python syntax, variables, data types, operators, conditional statements and loops. Includes beginner-friendly programming examples.',
        'alex@example.com',
        'Programming Fundamentals'
    ),

    (
        'Understanding Object-Oriented Programming',
        'Explains classes, objects, constructors, encapsulation, inheritance and polymorphism using practical Python examples.',
        'sarah@example.com',
        'Software Engineering'
    ),

    (
        'Introduction to Data Structures and Algorithms',
        'Explains arrays, lists, stacks, queues, searching, sorting and the importance of algorithm efficiency.',
        'alex@example.com',
        'Programming Fundamentals'
    ),

    (
        'Understanding Time and Space Complexity',
        'Introduces Big O notation and explains how to analyze the execution time and memory requirements of algorithms.',
        'david@example.com',
        'Programming Fundamentals'
    ),

    (
        'Git and GitHub for Software Developers',
        'A practical guide to repositories, commits, branches, merging, pushing changes and collaborating through GitHub.',
        'emma@example.com',
        'Software Engineering'
    ),

    (
        'Introduction to Backend Development',
        'Explains the role of backend systems, servers, databases, clients and request-response communication in web applications.',
        'sarah@example.com',
        'Backend Development'
    ),

    (
        'Understanding HTTP Methods',
        'Explains HTTP requests and responses, including GET, POST, PUT, PATCH and DELETE, with API examples.',
        'michael@example.com',
        'Backend Development'
    ),

    (
        'Introduction to REST APIs',
        'Explains REST architectural principles, endpoints, resources, HTTP status codes and JSON-based communication.',
        'michael@example.com',
        'Backend Development'
    ),

    (
        'Getting Started with Django',
        'Introduces Django project structure, applications, models, views, URL routing and the request-response lifecycle.',
        'sarah@example.com',
        'Backend Development'
    ),

    (
        'Connecting Python to PostgreSQL with Psycopg',
        'Demonstrates how Python applications establish database connections, execute SQL statements and retrieve records using Psycopg.',
        'david@example.com',
        'Database Engineering'
    ),

    (
        'Understanding Relational Database Design',
        'Explains tables, primary keys, foreign keys, relationships, normalization and database constraints.',
        'david@example.com',
        'Database Engineering'
    ),

    (
        'Introduction to SQL Joins',
        'Explains INNER JOIN, LEFT JOIN and other relational operations with examples involving related database tables.',
        'emma@example.com',
        'Database Engineering'
    ),

    (
        'Introduction to Microcontroller Architecture',
        'Explains the CPU, memory, registers, timers, GPIO peripherals and other essential components of a microcontroller.',
        'michael@example.com',
        'Embedded Systems & Firmware'
    ),

    (
        'Getting Started with Embedded C',
        'Introduces Embedded C programming, hardware registers, bit manipulation and the relationship between software and microcontroller peripherals.',
        'michael@example.com',
        'Embedded Systems & Firmware'
    ),

    (
        'Understanding ATmega328P GPIO Registers',
        'Explains DDRB, PORTB and PINB registers and demonstrates how to configure microcontroller pins as digital inputs and outputs.',
        'michael@example.com',
        'Embedded Systems & Firmware'
    ),

    (
        'Bit Manipulation in Embedded C',
        'Explains bitwise AND, OR, XOR, NOT, left shift and right shift operations for controlling hardware registers.',
        'michael@example.com',
        'Embedded Systems & Firmware'
    ),

    (
        'UART Communication in Microcontrollers',
        'Introduces asynchronous serial communication, baud rate, transmit and receive operations, and UART configuration concepts.',
        'alex@example.com',
        'IoT & Communication'
    ),

    (
        'Introduction to Electronic Circuit Design',
        'Explains resistors, capacitors, LEDs, transistors, voltage, current and fundamental principles of circuit design.',
        'emma@example.com',
        'Electronics & PCB Design'
    ),

    (
        'Simulating an ATmega328P LED Circuit in Proteus',
        'A practical simulation guide covering microcontroller connections, LED interfacing, firmware compilation and HEX file loading into Proteus.',
        'michael@example.com',
        'Simulation & Testing'
    ),

    (
        'Debugging Embedded Firmware',
        'Explains systematic firmware debugging, identifying hardware and software faults, inspecting register values and testing embedded applications.',
        'david@example.com',
        'Simulation & Testing'
    )

) AS v(title, content, user_email, category_name)
JOIN users u ON u.email = v.user_email
JOIN categories c ON c.name = v.category_name
WHERE NOT EXISTS (
    SELECT 1
    FROM documents existing
    WHERE existing.title = v.title
);


-- 5. DOCUMENT-TAG RELATIONSHIPS
-- Each document can have multiple tags.
-- The composite primary key prevents duplicate relationships.

INSERT INTO document_tags (document_id, tag_id)
SELECT d.id, t.id
FROM (
    VALUES
    ('Introduction to Python Programming',
     ARRAY['Python']::TEXT[]),

    ('Understanding Object-Oriented Programming',
     ARRAY['Python', 'OOP']::TEXT[]),

    ('Introduction to Data Structures and Algorithms',
     ARRAY['Python', 'DSA']::TEXT[]),

    ('Understanding Time and Space Complexity',
     ARRAY['DSA', 'Python']::TEXT[]),

    ('Git and GitHub for Software Developers',
     ARRAY['Git']::TEXT[]),

    ('Introduction to Backend Development',
     ARRAY['Python', 'REST API', 'HTTP']::TEXT[]),

    ('Understanding HTTP Methods',
     ARRAY['HTTP', 'REST API']::TEXT[]),

    ('Introduction to REST APIs',
     ARRAY['REST API', 'HTTP']::TEXT[]),

    ('Getting Started with Django',
     ARRAY['Python', 'Django']::TEXT[]),

    ('Connecting Python to PostgreSQL with Psycopg',
     ARRAY['Python', 'PostgreSQL', 'SQL']::TEXT[]),

    ('Understanding Relational Database Design',
     ARRAY['PostgreSQL', 'SQL']::TEXT[]),

    ('Introduction to SQL Joins',
     ARRAY['SQL', 'PostgreSQL']::TEXT[]),

    ('Introduction to Microcontroller Architecture',
     ARRAY['ATmega328P', 'AVR']::TEXT[]),

    ('Getting Started with Embedded C',
     ARRAY['Embedded C', 'AVR']::TEXT[]),

    ('Understanding ATmega328P GPIO Registers',
     ARRAY['ATmega328P', 'AVR', 'GPIO', 'Embedded C']::TEXT[]),

    ('Bit Manipulation in Embedded C',
     ARRAY['Embedded C', 'C Programming', 'AVR']::TEXT[]),

    ('UART Communication in Microcontrollers',
     ARRAY['UART', 'ATmega328P', 'Embedded C']::TEXT[]),

    ('Introduction to Electronic Circuit Design',
     ARRAY['C Programming']::TEXT[]),

    ('Simulating an ATmega328P LED Circuit in Proteus',
     ARRAY['Proteus', 'ATmega328P', 'GPIO']::TEXT[]),

    ('Debugging Embedded Firmware',
     ARRAY['Embedded C', 'AVR', 'Proteus']::TEXT[])

) AS v(document_title, tag_names)
JOIN documents d RAL unnest(v.tag_names) AS tag_name
CROSS JOIN LATERAL unnest(v.tag_names) AS tag_name
JOIN tags t ON t.name = tag_name
ON CONFLICT (document_id, tag_id) DO NOTHING;
