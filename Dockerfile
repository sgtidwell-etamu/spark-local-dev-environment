# Spark + PySpark in a container (local mode)
# Uses the official Apache Spark Docker image (includes Spark + Python)
FROM apache/spark:3.5.1-python3

ENV PYSPARK_PYTHON=python3
ENV PYSPARK_DRIVER_PYTHON=python3
ENV SPARK_HOME=/opt/spark
ENV PATH="$SPARK_HOME/bin:$PATH"
ENV PYTHONPATH="$SPARK_HOME/python:$SPARK_HOME/python/lib/py4j-src.zip"


ENV PYTHONUNBUFFERED=1
ENV PYSPARK_PYTHON=python3

WORKDIR /workspace

USER root

# Make `python` work and install Jupyter + PySpark once, permanently
RUN ln -s /usr/bin/python3 /usr/local/bin/python || true \
 && apt-get update \
 && apt-get install -y --no-install-recommends python3-pip \
 && python3 -m pip install --upgrade pip \
 && python3 -m pip install notebook ipykernel pyspark \
 && python3 -m ipykernel install --user --name sparkpy38 --display-name "Spark (Python 3.8 - Container)" \
 && rm -rf /var/lib/apt/lists/*

# Keep container alive for VS Code Dev Containers
CMD ["bash", "-lc", "sleep infinity"]

