# Multi-stage build for security and optimization
FROM python:3.9-slim as base

# Security: Create non-root user
RUN groupadd -r appuser && useradd -r -g appuser appuser

# Security: Set working directory
WORKDIR /app

# Security: Install system dependencies with minimal attack surface
RUN apt-get update && apt-get install -y \
    --no-install-recommends \
    postgresql-client \
    netcat-openbsd \
    curl \
    && rm -rf /var/lib/apt/lists/* \
    && apt-get clean

# Security: Copy requirements first for better layer caching
COPY requirements.txt .

# Security: Install Python dependencies with pinned versions
RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt

# Security: Copy application code
COPY . .

# Security: Copy and set executable permissions for entrypoint
COPY docker-entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

# Security: Set proper permissions
RUN chown -R appuser:appuser /app

# Security: Switch to non-root user
USER appuser

# Security: Expose port
EXPOSE 8000

# Security: Health check
HEALTHCHECK --interval=30s --timeout=30s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:8000/ || exit 1

# Security: Use entrypoint for proper initialization
ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]

# Security: Default command with proper signal handling
CMD ["gunicorn", "--bind", "0.0.0.0:8000", "--workers", "3", "--timeout", "120", "--keep-alive", "2", "--max-requests", "1000", "--max-requests-jitter", "100", "truck_signs_designs.wsgi:application"]
