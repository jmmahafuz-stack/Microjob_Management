# Micro Job Management System

### A Digital Platform for Service Booking & Workforce Management

\<p align="center">   \<strong>Connecting Customers with Skilled Workers Through a Simple, Reliable, and Organized Platform.\</strong> \</p>

\<p align="center">   \<a href="[https://microjob-management.onrender.com/](https://microjob-management.onrender.com/)">Live Website\</a> •   \<a href="[https://github.com/jmmahafuz-stack/Microjob_Management](https://github.com/jmmahafuz-stack/Microjob_Management)">GitHub Repository\</a> \</p>

---

## Project Overview

**Micro Job Management System (MJMS)** is a web-based service marketplace designed to connect customers with skilled workers. It provides an organized environment where customers can discover services, request jobs, communicate with workers, and manage bookings.

Workers can create professional profiles, showcase their skills, explore job opportunities, submit applications, and manage their work activities.

The platform also provides administrative tools for managing users, services, bookings, payments, complaints, and overall platform operations.

The primary goal of this project is to simplify service management, improve communication between customers and workers, and make the job booking process more efficient.

## Live Application

**Production Website:**
[https://microjob-management.onrender.com/](https://microjob-management.onrender.com/)

**Administration Panel:**
[https://microjob-management.onrender.com/admin/](https://microjob-management.onrender.com/admin/)

---

## Key Features

### 1. User Authentication & Account Management

- User registration and secure login.
- Email-based authentication.
- Role-based user management.
- Customer and worker account profiles.
- Profile information and profile picture management.
- Account status and notification preferences.

### 2. Customer Features

- Browse available services and categories.
- View service details and pricing.
- Create service requests.
- Submit job descriptions and supporting images.
- Select preferred dates and working schedules.
- Define an expected budget.
- Review worker applications and proposals.
- Manage bookings and job progress.
- Communicate with workers.
- Submit reviews and ratings.
- Create and track complaints.

### 3. Worker Features

- Create and manage professional worker profiles.
- Add skills, experience, and service areas.
- Select service categories.
- Submit applications for available jobs.
- Propose prices and estimated completion times.
- Manage job schedules and work status.
- Communicate with customers.
- Track earnings and payout information.
- Request payouts.
- Manage verification information.

### 4. Job & Booking Management

- Service booking and job request management.
- Worker application and response management.
- Price proposals and customer agreement.
- Job scheduling and status tracking.
- Booking-related messaging.
- File and attachment support.
- Job completion information.

### 5. Payment & Commission Management

- Payment record management.
- Transaction ID tracking.
- Payment status management.
- Platform commission calculation and records.
- Worker earnings tracking.
- Payout request management.
- Administrative payment verification and monitoring.

### 6. Reviews & Ratings

- Customer feedback system.
- Worker ratings.
- Written reviews.
- Review management.

### 7. Notifications & Complaints

- User notification system.
- Read and unread notification status.
- Complaint submission.
- Complaint status tracking.
- Administrative replies and complaint management.

### 8. Administration

- Django administration panel.
- User and account management.
- Service and category management.
- Booking and job monitoring.
- Payment and commission management.
- Worker profile and verification management.
- Complaint and review management.

---

## User Roles

| Role          | Responsibilities                                                                  |
| ------------- | --------------------------------------------------------------------------------- |
| Customer      | Browse services, request jobs, book services, communicate, and submit reviews.    |
| Worker        | Manage professional profiles, apply for jobs, complete work, and manage earnings. |
| Administrator | Manage users, services, bookings, payments, complaints, and platform operations.  |

---

## Technology Stack

| Category               | Technologies                           |
| ---------------------- | -------------------------------------- |
| Backend                | Python, Django                         |
| Frontend               | HTML5, CSS3, JavaScript, Bootstrap     |
| Database               | SQLite (current project configuration) |
| Image & Media Storage  | Cloudinary (deployment configuration)  |
| Static File Management | WhiteNoise                             |
| Application Server     | Gunicorn                               |
| Deployment Platform    | Render                                 |
| Version Control        | Git & GitHub                           |

---

## Project Architecture

The application is organized into separate Django applications to keep the codebase modular and maintainable.

```text
Micro-Job/
│
├── accounts/          # Authentication and user management
├── services/          # Services and categories
├── bookings/          # Bookings, jobs and applications
├── workers/           # Worker profiles and management
├── payments/          # Payments, commissions and payouts
├── reviews/            # Ratings and customer feedback
├── complaints/         # Complaint management
├── notifications/     # User notifications
├── dashboard/         # Dashboard and administration views
│
├── mjms/               # Main Django project configuration
├── templates/          # HTML templates
├── static/             # CSS, JavaScript and static assets
├── media/              # Local development media files
│
├── manage.py
├── requirements.txt
└── build.sh
```

---

## Getting Started

Follow these instructions to run the project on your local machine.

### Prerequisites

Make sure the following software is installed:

- Python 3.10 or later
- Git
- pip
- Visual Studio Code (recommended)

### 1. Clone the Repository

```bash
git clone https://github.com/jmmahafuz-stack/Microjob_Management.git
```

### 2. Navigate to the Project Directory

```bash
cd Microjob_Management
```

### 3. Create a Virtual Environment

```bash
python -m venv .venv
```

### 4. Activate the Virtual Environment

**Windows PowerShell:**

```powershell
.venv\Scripts\Activate.ps1
```

**Windows Command Prompt:**

```cmd
.venv\Scripts\activate
```

### 5. Install Dependencies

```bash
python -m pip install --upgrade pip
pip install -r requirements.txt
```

### 6. Apply Database Migrations

```bash
python manage.py migrate
```

### 7. Create an Administrator Account

```bash
python manage.py createsuperuser
```

Follow the prompts to create your administrator account.

### 8. Start the Development Server

```bash
python manage.py runserver
```

### 9. Open the Application

Main application:

```text
http://127.0.0.1:8000/
```

Django administration:

```text
http://127.0.0.1:8000/admin/
```

---

## Deployment

The application is deployed using **Render**.

**Live URL:** [https://microjob-management.onrender.com/](https://microjob-management.onrender.com/)

The deployment process uses:

- GitHub repository integration.
- Automated dependency installation.
- Django static file collection.
- Database migration during deployment.
- Gunicorn application server.
- Environment-based configuration.
- Cloudinary media storage configuration.

### Build Command

```bash
bash build.sh
```

### Start Command

```bash
gunicorn mjms.wsgi:application
```

### Environment Configuration

Configure sensitive settings through your hosting provider's environment variables.

| Variable                    | Purpose                           |
| --------------------------- | --------------------------------- |
| `SECRET_KEY`                | Django security key               |
| `DEBUG`                     | Debug mode configuration          |
| `CLOUDINARY_CLOUD_NAME`     | Cloudinary cloud name             |
| `CLOUDINARY_API_KEY`        | Cloudinary API key                |
| `CLOUDINARY_API_SECRET`     | Cloudinary API secret             |
| `DJANGO_SUPERUSER_EMAIL`    | Deployment administrator email    |
| `DJANGO_SUPERUSER_PASSWORD` | Deployment administrator password |

**Important:** Never commit secret keys, passwords, or API credentials to GitHub.

---

## Media & Static Files

The project uses separate handling for static assets and uploaded media.

- **Static files:** Managed through Django static file collection and WhiteNoise.
- **Uploaded media:** Cloudinary is configured for cloud-based media storage in the deployed application.
- Existing local media files must be migrated separately if they need to be available in cloud storage.

---

## Security Considerations

- Keep `DEBUG=False` in production.
- Store secret keys and credentials in environment variables.
- Never expose API secrets or administrator passwords.
- Use secure production configuration.
- Keep dependencies updated.
- Configure persistent production database storage before relying on the application for long-term data retention.

---

## Future Improvements

Potential improvements for future development include:

- Persistent PostgreSQL database integration.
- Online payment gateway integration.
- Real-time messaging.
- Advanced search and filtering.
- Improved analytics and reporting.
- Enhanced worker verification workflows.
- Automated email notifications.
- Performance optimization and scalability improvements.

---

## Project Information

| Item         | Details                             |
| ------------ | ----------------------------------- |
| Project Name | Micro Job Management System         |
| Project Type | Web Application                     |
| Framework    | Django                              |
| Language     | Python                              |
| Repository   | jmmahafuz-stack/Microjob_Management |
| Hosting      | Render                              |
| Status       | Deployed                            |

---

## Author

**Developed as a Django-based service marketplace project.**

GitHub: [https://github.com/jmmahafuz-stack](https://github.com/jmmahafuz-stack)

---

\<p align="center">
&#x20; \<strong>Micro Job Management System\</strong>\<br/>
&#x20; Connecting Skills, Services, and Opportunities.
\</p>
