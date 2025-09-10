#!/usr/bin/env bash
set -e

echo "Waiting for postgres to connect ..."

while ! nc -z ${DB_HOST:-db} ${DB_PORT:-5432}; do
  sleep 0.1
done

echo "PostgreSQL is active"

# Run migrations
echo "Running database migrations..."
python manage.py makemigrations
python manage.py migrate

# Collect static files
echo "Collecting static files..."
python manage.py collectstatic --noinput

# Create superuser if it doesn't exist
echo "Creating superuser if not exists..."
python manage.py shell -c "
from django.contrib.auth import get_user_model
User = get_user_model()
if not User.objects.filter(username='${DJANGO_SUPERUSER_USERNAME:-admin}').exists():
    User.objects.create_superuser(
        username='${DJANGO_SUPERUSER_USERNAME:-admin}',
        email='${DJANGO_SUPERUSER_EMAIL:-admin@example.com}',
        password='${DJANGO_SUPERUSER_PASSWORD:-admin123}'
    )
    print('Superuser created successfully')
else:
    print('Superuser already exists')
"

echo "Starting application..."
# Use gunicorn for production (not runserver)
gunicorn truck_signs_designs.wsgi:application --bind 0.0.0.0:8020 --workers 3