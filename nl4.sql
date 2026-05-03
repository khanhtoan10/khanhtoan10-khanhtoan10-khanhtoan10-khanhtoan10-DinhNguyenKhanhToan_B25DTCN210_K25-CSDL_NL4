SELECT * 
FROM students 
WHERE date_of_birth > (SELECT date_of_birth FROM students WHERE id = 'SV001');

SELECT 
    s.full_name, 
    s.id, 
    e.score
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Tiếng Anh Giao Tiếp'
  AND e.score = (
      SELECT MAX(score) 
      FROM enrollments e2
      JOIN courses c2 ON e2.course_id = c2.id
      WHERE c2.course_name = 'Tiếng Anh Giao Tiếp'
  );

SELECT * 
FROM students 
WHERE id NOT IN (SELECT DISTINCT student_id FROM enrollments);

DELETE FROM enrollments 
WHERE course_id = (SELECT id FROM courses WHERE course_name = 'Triết học');

DELETE FROM courses 
WHERE course_name = 'Triết học';