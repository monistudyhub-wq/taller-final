# Documento Explicativo

## Modelo Conceptual
El sistema gestiona estudiantes, profesores, cursos, secciones y calificaciones.

## Decisiones de diseño
- Relaciones N:M entre estudiantes y secciones (tabla `enrollment`).
- Evaluaciones y notas ligadas a secciones.
- Uso de triggers para validar ponderaciones.

## Consultas
Incluye consultas de promedio ponderado, alumnos en riesgo y top cursos por matrícula.
