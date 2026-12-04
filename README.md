# SafeRoute — Ingeniería de Requisitos (1ASI0786)

Repositorio oficial del proyecto **SafeRoute — Reporte colaborativo de zonas peligrosas**, desarrollado para el curso **1ASI0786 Ingeniería de Requisitos** (UPC, Ciclo 2026-20, NRC 16652).

## Integrantes del Equipo (Startup SafeRoute)
- **Fabricio Emiliano Huamani Huaman** (`U20251L137`) — Team Leader & Data Logic Specialist
- **Neill Josué Chipana Cuba** (`U202520701`) — Lead Backend Developer
- **Carlos Sebastian Garcia Alvarez** (`U202520297`) — Systems Analyst & QA Tester
- **Fabio Andres Hinostroza Chuquihuaccha** (`U20251J540`) — Mobile Developer
- **Luis Alonso Llanque Ortega** (`U20251K560`) — UI/UX Designer
- **James Anthony Urbano Huayta** (`U202427223`) — Cloud & Map Specialist

## Estructura del Repositorio
```text
SafeRoutes---Ingenieria-de-Requisitos/
├── README.md
├── requirements.txt
└── features/
    ├── EP01_visualizacion_mapa.feature       # US01, US02 (Core Business Epic 1)
    ├── EP02_reportes_validacion.feature      # US03, US04 (Core Business Epic 2)
    ├── EP03_modo_copiloto.feature            # US05, US06 (Core Business Epic 3)
    ├── NFR_atributos_calidad.feature         # NF01, NF02, NF03, NF04 (4 NFR Obligatorias)
    └── steps/
        └── saferoute_steps.py                # Definiciones de pasos BDD (Behave/Python)
```

## Ejecución de Pruebas de Aceptación (BDD)
```bash
pip install -r requirements.txt
behave features/
```
