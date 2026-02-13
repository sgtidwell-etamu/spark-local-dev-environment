# Apache Spark Local Development Environment (Docker + VS Code)

This repository provides a containerized Apache Spark + PySpark environment designed for local development and coursework.

The goal is to offer a clean, reproducible setup that avoids modifying a host machine’s Python installation while still allowing full Spark functionality, including notebooks and the Spark Web UI.

---

## ⚠️ Academic Use Notice

This repository is provided as an **optional development environment**.  
Students should still follow course requirements and ensure they understand the Spark installation process.

---

## Why Use This?

Installing Spark locally can introduce dependency conflicts with existing Python environments.  
This containerized approach provides:

✅ Environment isolation  
✅ Reproducible setup  
✅ Fast onboarding  
✅ Zero host pollution  
✅ Integrated notebook support  

This mirrors modern data engineering practices where containerized infrastructure is preferred over direct host installations.

---

## Tech Stack

- Apache Spark (Official Docker Image)
- PySpark
- Jupyter Notebook
- Docker / Docker Compose
- VS Code Dev Containers (optional but recommended)

---

## Quick Start

### 1. Clone the Repository

```bash
git clone <repo-url>
cd spark-devcontainer
