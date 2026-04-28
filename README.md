# JKUAT Karen Campus - Neo4j Database

A comprehensive Neo4j graph database for managing a university system at JKUAT Karen Campus. This database models the relationships between Campus, Departments, Courses, Lecturers, and Students.

## Database Schema

### Nodes

- **Campus**: Represents the university campus
  - Properties: `name`, `location`, `established`, `type`

- **Department**: Academic departments
  - Properties: `name`, `code`

- **Course**: Courses offered by departments
  - Properties: `code`, `name`, `credits`, `year`

- **Lecturer**: Faculty members teaching courses
  - Properties: `id`, `name`, `rank`

- **Student**: Students enrolled in courses
  - Properties: `regNo`, `name`, `year`

### Relationships

- `Campus -[:HAS_DEPARTMENT]-> Department`
- `Department -[:OFFERS_COURSE]-> Course`
- `Lecturer -[:TEACHES]-> Course`
- `Student -[:ENROLLED_IN]-> Course` (with semester property)

## File Structure

- `database.cypher` - Contains all CREATE statements, relationships, and example queries

## Usage

### 1. Load Data into Neo4j

1. Open Neo4j Browser or Desktop
2. Copy and execute the content from `database.cypher`
3. The script will create all nodes and relationships

### 2. Run Queries

The `database.cypher` file includes 5 example queries:

**Query 1: Show all courses offered by IT Department**
```cypher
MATCH (dept:Department { code: "IT" })-[:OFFERS_COURSE]->(course:Course)
RETURN dept.name, course.code, course.name
ORDER BY course.year, course.code;
```

**Query 2: Show which students are in a specific course**
```cypher
MATCH (student:Student)-[:ENROLLED_IN]->(course:Course { code: "CS301" })
RETURN student.name, student.regNo, course.code, course.name;
```

**Query 3: Show lecturer and their courses**
```cypher
MATCH (lecturer:Lecturer)-[:TEACHES]->(course:Course)
RETURN lecturer.name, lecturer.rank, course.code, course.name
ORDER BY lecturer.name;
```

**Query 4: Show campus structure**
```cypher
MATCH (campus:Campus)-[:HAS_DEPARTMENT]->(dept:Department)-[:OFFERS_COURSE]->(course:Course)
RETURN campus.name, dept.name, course.code, course.name, course.year;
```

**Query 5: Find students and their lecturers**
```cypher
MATCH (student:Student)-[:ENROLLED_IN]->(course:Course)<-[:TEACHES]-(lecturer:Lecturer)
RETURN student.name, course.code, course.name, lecturer.name, lecturer.rank;
```

## Sample Data

### Departments
- Information Technology (IT)
- Data Science & Analytics (DSA)
- Law (LLB)

### Students
- Brian Kamau (Year 3)
- Aisha Muthoni (Year 3)
- David Otieno (Year 4)
- Grace Wanjiku (Year 4)

### Lecturers
- Dr. Mwangi Njoroge (Associate Professor)
- Dr. Amina Hassan (Senior Lecturer)
- Mr. Kevin Ochieng (Lecturer)
- Dr. Faith Wambui (Associate Professor)

### Courses
- CS301 - Database Systems
- CS401 - NoSQL Databases
- CS402 - Artificial Intelligence
- SWE302 - Software Engineering
- DSA401 - Machine Learning
- IT201 - Computer Networks
- CS202 - Operating Systems
- CS201 - Data Structures

## Requirements

- Neo4j (4.0 or higher)
- Cypher Query Language support

## Installation

1. Clone this repository
2. Open Neo4j Browser or Neo4j Desktop
3. Execute the queries from `database.cypher`

## License

This project is open source and available under the MIT License.

## Author

Created for JKUAT Karen Campus database modeling project.
