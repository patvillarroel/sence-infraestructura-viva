-- Prototipado de la lógica SQL (probado en SQLiteOnline).
-- El modelo transaccional se ejecuta en producción sobre PostgreSQL de RDS.

CREATE TABLE users (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  department TEXT NOT NULL
);

CREATE TABLE tickets (
  id INTEGER PRIMARY KEY,
  user_id INTEGER NOT NULL,
  status TEXT NOT NULL,
  priority TEXT NOT NULL,
  created_at TEXT NOT NULL,
  FOREIGN KEY (user_id) REFERENCES users(id)
);

INSERT INTO users VALUES
  (1,'Ana','soporte'),(2,'Luis','ventas'),(3,'Marta','finanzas');

INSERT INTO tickets VALUES
  (1,1,'open','high','2026-07-01'),
  (2,2,'closed','low','2026-07-02'),
  (3,1,'open','medium','2026-07-03'),
  (4,3,'open','high','2026-07-04');

-- Q1: tickets abiertos con su responsable (JOIN)
SELECT t.id, u.name, t.priority
FROM tickets t JOIN users u ON u.id = t.user_id
WHERE t.status = 'open';

-- Q2: conteo por departamento (GROUP BY)
SELECT u.department, COUNT(*) AS total
FROM tickets t JOIN users u ON u.id = t.user_id
GROUP BY u.department;

-- Q3: prioridad alta por fecha (ORDER BY)
SELECT id, priority, created_at FROM tickets
WHERE priority = 'high' ORDER BY created_at;

-- Q4: cerrar un ticket (UPDATE)
UPDATE tickets SET status = 'closed' WHERE id = 1;

-- Q5: verificar el cambio
SELECT id, status FROM tickets WHERE id = 1;
