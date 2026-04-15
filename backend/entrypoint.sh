#!/bin/sh

echo "Waiting for postgres..."

while ! nc -z db 5432; do
  sleep 1
done

echo "PostgreSQL started"

echo "Apply migrations"
python manage.py migrate

echo "Collect static"
python manage.py collectstatic --noinput

echo "Start server"
exec gunicorn backend.wsgi:application --bind 0.0.0.0:8000