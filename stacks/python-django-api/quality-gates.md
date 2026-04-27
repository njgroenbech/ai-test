# Python Django Backend Quality Gates

Baseline verification:

```bash
scripts/verify
```

Required Django backend commands:

```bash
cd backend && python3 -m pip install -r requirements.txt
cd backend && python3 manage.py check
cd backend && python3 manage.py test
```

Use these additional checks when the change touches schema, auth, or other
high-risk backend behavior:

```bash
cd backend && python3 manage.py makemigrations --check --dry-run
cd backend && python3 -m compileall .
```
