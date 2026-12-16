# Coachify
 
> 🚧 **Estado del proyecto:** En desarrollo activo — *Fase actual: Base de datos relacional (SQLite 3FN) y capa de conexión en Python completadas. Siguiente: datos semilla y API REST.*
 
**Coachify** es una plataforma multiplataforma (Android y Escritorio) de intermediación deportiva y entrenamiento personal. Su objetivo es conectar a deportistas con entrenadores personales cualificados mediante búsqueda multicriterio, recomendación por afinidad (*Machine Learning*), gestión de reservas sin solapamientos y reputación verificada (*NLP*).
 
Proyecto desarrollado como **Trabajo de Fin de Grado (TFG)** del Ciclo Formativo de Grado Superior en **Desarrollo de Aplicaciones Multiplataforma (DAM)** — Centro Educativo TAME.
 
---
 
## Progreso del Desarrollo (Roadmap)
 
El desarrollo se organiza en dos bloques: primero se construye el **producto base completo** (flujo buscar → reservar → valorar, funcionando en Android y Escritorio) y después se añade la **capa de inteligencia** (ML y NLP) sobre una aplicación ya operativa.
 
- [x] **Fase 1 — Modelado de Datos y Persistencia (SQLite 3FN):**
  - Diseño e implementación del esquema relacional normalizado en **Tercera Forma Normal (3FN)** con **14 tablas**, claves foráneas estrictas e índices de rendimiento.
  - Carga de los **6 catálogos maestros** (`rol`, `modalidad`, `especialidad`, `nivel_experiencia`, `estado_reserva`, `lesiones`).
  - Configuración de la capa de conexión en Python (`backend/app/database.py`) con modo concurrente `WAL` y validación referencial activa.
- [ ] **Fase 2 — Datos Semilla:**
  - Script de población inicial (`seed.py`) con perfiles de entrenadores, clientes, disponibilidades, reservas y reseñas de prueba.
  - Datos de ejemplo reproducibles que sirven para desarrollar y probar la API, el cliente y, más adelante, entrenar los modelos.
- [ ] **Fase 3 — Backend y API REST (FastAPI):**
  - Autenticación con JWT y control de acceso por roles (Cliente / Entrenador).
  - Endpoints de directorio y búsqueda multicriterio, gestión de disponibilidad, reservas y reseñas.
  - Validación de esquemas con Pydantic y lógica transaccional para evitar solapamientos en las reservas.
  - Tests automatizados (`pytest`) de las reglas críticas: agenda, reseñas verificadas y autenticación.
- [ ] **Fase 4 — Cliente Multiplataforma (Kotlin Multiplatform):**
  - Desarrollo de interfaz compartida en Compose Multiplatform (Android + Escritorio) conectada a la API mediante Ktor Client.
  - Flujo completo del **MVP**: registro/login, búsqueda de entrenadores, perfil, reserva de citas, agenda del entrenador y reseñas.
- [ ] **Fase 5 — Machine Learning y NLP:**
  - Entrenamiento de modelos explicables con `scikit-learn`: cálculo de afinidad **% Match** (*TF-IDF + Similitud del Coseno*) y extracción automática de fortalezas en reseñas (*NLP*).
  - Comparación frente a un *baseline* por reglas y evaluación con métricas (Precision@K, NDCG para la recomendación; F1 por etiqueta para el clasificador).
  - Integración en la API (`/match`, etiquetado de reseñas) y en el cliente (asistente «Encuentra tu Coach Ideal»).
- [ ] **Fase 6 — Cierre del proyecto:**
  - Pruebas finales, despliegue, documentación técnica y memoria del TFG.
  - Preparación de la presentación y la demo.
 
---
 
## Arquitectura Prevista
 
El sistema se plantea bajo una arquitectura **cliente-servidor desacoplada** dentro de un mismo repositorio:
 
| Capa | Tecnología | Estado |
| :--- | :--- | :--- |
| **Persistencia Relacional** | SQLite 3 (`WAL` + `foreign_keys = ON`) | Implementado |
| **Backend / API REST** | Python 3.11+ + FastAPI + Pydantic | En progreso (conexión BD lista) |
| **Frontend Multiplataforma** | Kotlin Multiplatform + Compose Multiplatform | Pendiente |
| **Machine Learning** | `scikit-learn` + `pandas` + `joblib` | Pendiente |
 
---
 
## Modelo de Datos Implementado (3FN)
 
La base de datos actual consta de **14 tablas** organizadas en cuatro bloques funcionales:
 
1. **Catálogos maestros (6 tablas):** `rol`, `modalidad`, `especialidad`, `nivel_experiencia`, `estado_reserva`, `lesiones`.
2. **Supertipo y especialización 1:1 (3 tablas):** `usuario` (datos comunes de acceso y contacto) se bifurca simétricamente en `cliente` (preferencias y objetivos deportivos) y `entrenador` (perfil profesional, tarifa y valoración).
3. **Relaciones N:M y agenda semanal (3 tablas):** `entrenador_modalidad`, `entrenador_especialidad` (con índice único parcial que garantiza como máximo una especialidad principal por entrenador) y `disponibilidad`.
4. **Transacciones y valoraciones (2 tablas):** `reserva` y `resenya` (vinculada `1:1` a una reserva completada).
 
---
 
## Estructura Actual del Repositorio
 
```text
Coachify/
├── backend/
│   └── app/
│       ├── __init__.py
│       └── database.py       # Gestión de conexiones SQLite (WAL y claves foráneas)
├── .gitignore
└── README.md
```
 
*(Nota: el archivo local `backend/coachify.db` está excluido del control de versiones mediante `.gitignore`).*
 
---
 
## Autor
 
* **Pablo** — 2.º CFGS Desarrollo de Aplicaciones Multiplataforma (DAM), TAME.
 