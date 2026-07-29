# Infraestructura Viva

Propuesta de migración del entorno on-premise de **Soluciones Digitales ACME** a la nube de AWS, desarrollada como proyecto de portafolio (Módulo 4, Fundamentos de tecnología Cloud).

La solución cubre ocho dominios de una arquitectura cloud completa: almacenamiento, base de datos relacional, base de datos NoSQL, cómputo, red, mensajería, distribución web y monitoreo. Todo se desplegó en la cuenta personal (AWS Free Plan con créditos), región `us-east-2` (Ohio), operando por consola.

## Arquitectura

La aplicación es una plataforma interna de gestión de tickets para las áreas de ventas, soporte y finanzas. El diseño separa dos planos de entrada y un flujo asíncrono:

- **Plano estático:** Usuario → CloudFront → S3 (bucket privado con OAC).
- **Plano dinámico:** Usuario → ALB → EC2 (subred privada) → RDS PostgreSQL.
- **Flujo asíncrono:** SQS → Lambda → DynamoDB + SNS (alerta a soporte).
- **Monitoreo:** CloudWatch sobre las tres capas, con alarmas y acción automática.

El diagrama editable está en `diagrama.drawio` (simbología AWS 2026).

## Estructura del repositorio

```
infraestructura-viva/
├── README.md                  Este archivo
├── diagrama.drawio            Diagrama de arquitectura (editable)
├── src/
│   ├── lambda_function.py      Consumidor SQS → DynamoDB + SNS
│   ├── iam-inline-policy.json  Política de permisos de la Lambda
│   └── user-data.sh            Arranque del servidor web en EC2
└── sql/
    └── queries.sql             Modelo y consultas (probadas en SQLiteOnline)
```

