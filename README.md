# START-LINK: Startup–Investor Collaboration Platform

A web platform where **startups** can register, post projects that need funding and request collaboration with other startups, and **investors** can sign up and find startups in their domain of interest. Admins verify startups and investors before they go live.

## Features
- Startup registration, login and session-based dashboard
- Startups post projects with domain, description and investment required
- Collaboration requests between startups on posted projects (pending / accepted / rejected)
- Investor registration with domain of interest and investment type (Seed, Angel, VC, PE)
- Admin approval workflow for startups and investors
- Team invitations by email with roles (founder / member) and email verification tokens
- Messaging between startups and investors

## Tech stack
Python · Flask (blueprints, Jinja templates, sessions) · MySQL (Flask-MySQLdb) · HTML / CSS

## Database design
9 related MySQL tables (see `DB.sql`): `startups`, `users`, `investors`, `admin_users`, `projects`, `collaboration_requests`, `messages`, `verification_tokens`, `invitations`, with foreign keys and status enums for approval workflows.

## Project structure
```
webproject2/
├── app.py        # Flask app, MySQL config, blueprint registration
├── config.py     # Database settings
├── db.py         # MySQL connection
├── DB.sql        # Database schema
├── routes/       # startup.py, investor.py blueprints
└── templates/    # Jinja HTML pages
```

## Run locally
```bash
pip install flask flask-mysqldb
mysql -u root -p < DB.sql      # create the tables in a START_LINK database
python app.py                  # http://127.0.0.1:5000
```

## Roadmap
- Hash passwords with bcrypt and move secrets to environment variables
- Investor dashboard with project search and filters
