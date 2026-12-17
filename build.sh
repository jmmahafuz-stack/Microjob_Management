
#!/usr/bin/env bash
set -o errexit

python -m pip install -r requirements.txt

python manage.py collectstatic --noinput

python manage.py migrate

# Create or update admin account from Render environment variables
if [ -n "${DJANGO_SUPERUSER_EMAIL:-}" ] && [ -n "${DJANGO_SUPERUSER_PASSWORD:-}" ]; then
python manage.py shell <<'PY'
import os
from django.contrib.auth import get_user_model

User = get_user_model()
email = os.environ["DJANGO_SUPERUSER_EMAIL"]
password = os.environ["DJANGO_SUPERUSER_PASSWORD"]

user = User.objects.filter(**{User.USERNAME_FIELD: email}).first()

if user is None:
    user = User.objects.create_superuser(
        **{User.USERNAME_FIELD: email},
        password=password
    )
else:
    user.is_staff = True
    user.is_superuser = True
    user.set_password(password)
    user.save()

print("Admin account created or updated successfully.")
PY
fi
