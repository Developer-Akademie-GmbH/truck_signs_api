#!/bin/bash
# Security: Docker entrypoint script with proper error handling
set -e

# Security: Function to wait for database
wait_for_db() {
    echo "Security: Waiting for database connection..."
    while ! nc -z "${DB_HOST:-localhost}" "${DB_PORT:-5432}"; do
        echo "Security: Database not ready, waiting..."
        sleep 2
    done
    echo "Security: Database connection established"
}

# Security: Function to run Django management commands safely
run_django_command() {
    echo "Security: Running Django command: $1"
    python manage.py "$1" --noinput
}

# Security: Main execution logic
main() {
    # Security: Wait for database if DB_HOST is set
    if [ -n "${DB_HOST}" ]; then
        wait_for_db
    fi

    # Security: Collect static files
    run_django_command "collectstatic"

    # Security: Run database migrations
    run_django_command "migrate"

    # Security: Create superuser if specified
    if [ -n "${DJANGO_SUPERUSER_USERNAME}" ] && [ -n "${DJANGO_SUPERUSER_EMAIL}" ] && [ -n "${DJANGO_SUPERUSER_PASSWORD}" ]; then
        echo "Security: Creating superuser..."
        python manage.py createsuperuser --noinput --username "${DJANGO_SUPERUSER_USERNAME}" --email "${DJANGO_SUPERUSER_EMAIL}" || true
    fi

    # Security: Start application
    echo "Security: Starting Django application..."
    exec "$@"
}

# Security: Execute main function with all arguments
main "$@"
