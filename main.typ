#import "template.typ": *

#show: template.with("Gonçalo Oliveira")

#header(
  "Software Engineer",
  (
    link: "mailto:hello@museful.dev",
    text: "hello@museful.dev",
  ),
  (
    link: "https://github.com/musefuldotdev",
    text: "github.com/musefuldotdev",
  ),
)

#education(
  (
    title: "Bachelor of Science in Computer Engineering",
    date: datetime(
      year: 2026,
      month: 1,
      day: 1, // Placeholder.
    ),
    institution: [ISCTE -- Instituto Universitário de Lisboa],
    description: [
      - Relevant Coursework: Algorithms & Data Structures, Algorithm Design & Analysis, Object-Oriented Programming, Concurrent & Parallel Programming, Databases
    ],
  ),
)

#technical_skills(
  (
    title: "Programming Languages",
    items: (
      "Java",
      "Kotlin",
      "Python",
      "Bash/Shell",
      "SQL",
    ),
  ),
  (
    title: "Tools & Infrastructure",
    items: (
      "Git",
      "Maven",
      "Gradle",
      "Linux",
      "Docker",
    ),
  ),
  (
    title: "Databases",
    items: (
      "SQLite",
      "MySQL",
      "MongoDB",
    ),
  ),
  (
    title: "Methodologies",
    items: (
      "Infrastructure as Code",
      "Containerization",
      "Multithreading",
      "Agile",
    ),
  ),
)

#projects(
  (
    title: "Maze Solver",
    date: (
      start: datetime(
        year: 2025,
        month: 9,
        day: 1, // Placeholder.
      ),
      end: datetime(
        year: 2025,
        month: 12,
        day: 1, // Placeholder.
      ),
    ),
    description: [
      - Improved success rates and speed by using Python multithreading and a reinforcement learning strategy based on Q-learning.
    ],
  ),
  (
    title: "Labyrinth",
    date: (
      start: datetime(
        year: 2025,
        month: 2,
        day: 1, // Placeholder.
      ),
      end: datetime(
        year: 2025,
        month: 6,
        day: 1, // Placeholder.
      ),
    ),
    description: [
      - Implemented fault tolerance through a hybrid distributed MySQL and MongoDB database.
      - Designed a solution for gathering sensor data in real time via MQTT using Java multithreading.
      - Developed a test suite to simulate real-world fault scenarios locally using Bash/Shell scripting and Docker containerization.
    ],
  ),
  (
    title: "XQL (XML Query Language)",
    date: (
      start: datetime(
        year: 2025,
        month: 2,
        day: 1, // Placeholder.
      ),
      end: datetime(
        year: 2025,
        month: 6,
        day: 1, // Placeholder.
      ),
    ),
    description: [
      - Implemented structured data parsing via AST tokenization using the ANTLR framework and Kotlin's pattern-matching capabilities.
    ],
  ),
  (
    title: "Torrenting Client",
    date: (
      start: datetime(
        year: 2024,
        month: 9,
        day: 1, // Placeholder.
      ),
      end: datetime(
        year: 2024,
        month: 12,
        day: 1, // Placeholder.
      ),
    ),
    description: [
      - Ensured high availability by using Java asynchronous I/O to eliminate node-blocking queues.
    ],
  ),
)

#awards(
  (
    title: "3rd Place, FISTA23 CTF Competition (Capture The Flag)",
    institution: [ISCTE -- Instituto Universitário de Lisboa],
  ),
)

#certifications(
  (
    title: "First Certificate in English, CEFR C1",
    institution: "Cambridge Assessment English",
  ),
)

#languages(
  (
    name: "Portuguese",
    proficiency: "Native",
  ),
  (
    name: "English",
    proficiency: "CEFR C1, Full Professional Proficiency",
  ),
)
