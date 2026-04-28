// ============================================
// JKUAT Karen Campus - University Database
// ============================================

// 1. CREATE CAMPUS
CREATE (:Campus {
  name: "JKUAT Karen Campus",
  location: "Karen, Nairobi",
  established: "2007",
  type: "Constituent College"
});

// 2. CREATE DEPARTMENTS
CREATE
  (it:Department { name: "Information Technology", code: "IT" }),
  (dsa:Department { name: "Data Science & Analytics", code: "DSA" }),
  (law:Department { name: "Law", code: "LLB" });

// 3. CREATE COURSES
CREATE
  (db:Course { code: "CS301", name: "Database Systems", credits: 3, year: 3 }),
  (ns:Course { code: "CS401", name: "NoSQL Databases", credits: 3, year: 4 }),
  (ai:Course { code: "CS402", name: "Artificial Intelligence", credits: 3, year: 4 }),
  (se:Course { code: "SWE302", name: "Software Engineering", credits: 3, year: 3 }),
  (ml:Course { code: "DSA401", name: "Machine Learning", credits: 3, year: 4 }),
  (nw:Course { code: "IT201", name: "Computer Networks", credits: 3, year: 2 }),
  (os:Course { code: "CS202", name: "Operating Systems", credits: 3, year: 2 }),
  (ds2:Course { code: "CS201", name: "Data Structures", credits: 3, year: 2 });

// 4. CREATE LECTURERS
CREATE
  (l1:Lecturer { id: "L001", name: "Dr. Mwangi Njoroge", rank: "Associate Professor" }),
  (l2:Lecturer { id: "L002", name: "Dr. Amina Hassan", rank: "Senior Lecturer" }),
  (l3:Lecturer { id: "L003", name: "Mr. Kevin Ochieng", rank: "Lecturer" }),
  (l4:Lecturer { id: "L004", name: "Dr. Faith Wambui", rank: "Associate Professor" });

// 5. CREATE STUDENTS
CREATE
  (s1:Student { regNo: "SCT221-C001-0001/2023", name: "Brian Kamau", year: 3 }),
  (s2:Student { regNo: "SCT221-C002-0010/2023", name: "Aisha Muthoni", year: 3 }),
  (s3:Student { regNo: "SCT221-C002-0023/2022", name: "David Otieno", year: 4 }),
  (s4:Student { regNo: "SCT213-C002-0001/2022", name: "Grace Wanjiku", year: 4 });

// ============================================
// CREATE RELATIONSHIPS
// ============================================

// Campus has Departments
MATCH (campus:Campus { name: "JKUAT Karen Campus" }), (it:Department { code: "IT" }), (dsa:Department { code: "DSA" }), (law:Department { code: "LLB" })
CREATE
  (campus)-[:HAS_DEPARTMENT]->(it),
  (campus)-[:HAS_DEPARTMENT]->(dsa),
  (campus)-[:HAS_DEPARTMENT]->(law);

// Departments have Courses
MATCH (it:Department { code: "IT" }), 
      (dsa:Department { code: "DSA" }),
      (db:Course { code: "CS301" }), (ns:Course { code: "CS401" }), (ai:Course { code: "CS402" }),
      (se:Course { code: "SWE302" }), (ml:Course { code: "DSA401" }), (nw:Course { code: "IT201" }),
      (os:Course { code: "CS202" }), (ds2:Course { code: "CS201" })
CREATE
  (it)-[:OFFERS_COURSE]->(db),
  (it)-[:OFFERS_COURSE]->(ns),
  (it)-[:OFFERS_COURSE]->(ai),
  (it)-[:OFFERS_COURSE]->(se),
  (it)-[:OFFERS_COURSE]->(nw),
  (it)-[:OFFERS_COURSE]->(os),
  (dsa)-[:OFFERS_COURSE]->(ml),
  (dsa)-[:OFFERS_COURSE]->(ds2);

// Lecturers teach Courses
MATCH (l1:Lecturer { id: "L001" }), (l2:Lecturer { id: "L002" }), (l3:Lecturer { id: "L003" }), (l4:Lecturer { id: "L004" }),
      (db:Course { code: "CS301" }), (ns:Course { code: "CS401" }), (ai:Course { code: "CS402" }),
      (se:Course { code: "SWE302" }), (ml:Course { code: "DSA401" })
CREATE
  (l1)-[:TEACHES]->(db),
  (l2)-[:TEACHES]->(ns),
  (l2)-[:TEACHES]->(ai),
  (l3)-[:TEACHES]->(se),
  (l4)-[:TEACHES]->(ml);

// Students enroll in Courses
MATCH (s1:Student { regNo: "SCT221-C001-0001/2023" }), (s2:Student { regNo: "SCT221-C002-0010/2023" }),
      (s3:Student { regNo: "SCT221-C002-0023/2022" }), (s4:Student { regNo: "SCT213-C002-0001/2022" }),
      (db:Course { code: "CS301" }), (ns:Course { code: "CS401" }), (ai:Course { code: "CS402" }),
      (se:Course { code: "SWE302" }), (ml:Course { code: "DSA401" })
CREATE
  (s1)-[:ENROLLED_IN { semester: "Fall 2024" }]->(db),
  (s1)-[:ENROLLED_IN { semester: "Fall 2024" }]->(se),
  (s2)-[:ENROLLED_IN { semester: "Fall 2024" }]->(db),
  (s2)-[:ENROLLED_IN { semester: "Fall 2024" }]->(se),
  (s3)-[:ENROLLED_IN { semester: "Fall 2024" }]->(ns),
  (s3)-[:ENROLLED_IN { semester: "Fall 2024" }]->(ai),
  (s4)-[:ENROLLED_IN { semester: "Fall 2024" }]->(ml),
  (s4)-[:ENROLLED_IN { semester: "Fall 2024" }]->(ai);

// ============================================
// QUERY EXAMPLES
// ============================================

// Query 1: Show all courses offered by IT Department
MATCH (dept:Department { code: "IT" })-[:OFFERS_COURSE]->(course:Course)
RETURN dept.name, course.code, course.name
ORDER BY course.year, course.code;

// Query 2: Show which students are in a specific course
MATCH (student:Student)-[:ENROLLED_IN]->(course:Course { code: "CS301" })
RETURN student.name, student.regNo, course.code, course.name;

// Query 3: Show lecturer and their courses
MATCH (lecturer:Lecturer)-[:TEACHES]->(course:Course)
RETURN lecturer.name, lecturer.rank, course.code, course.name
ORDER BY lecturer.name;

// Query 4: Show campus structure (Campus -> Department -> Course)
MATCH (campus:Campus)-[:HAS_DEPARTMENT]->(dept:Department)-[:OFFERS_COURSE]->(course:Course)
RETURN campus.name, dept.name, course.code, course.name, course.year;

// Query 5: Find students and their lecturers through courses
MATCH (student:Student)-[:ENROLLED_IN]->(course:Course)<-[:TEACHES]-(lecturer:Lecturer)
RETURN student.name, course.code, course.name, lecturer.name, lecturer.rank;
