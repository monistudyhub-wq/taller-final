-- Consulta: Promedio ponderado por estudiante
SELECT s.first_name || ' ' || s.last_name AS student_name,
       ROUND(SUM(g.score * a.weight) / SUM(a.weight),2) AS weighted_avg
FROM student s
JOIN enrollment e ON s.id_student = e.id_student
JOIN grade g ON e.id_enrollment = g.id_enrollment
JOIN assessment a ON g.id_assessment = a.id_assessment
WHERE e.id_section = 1
GROUP BY s.id_student, student_name;
