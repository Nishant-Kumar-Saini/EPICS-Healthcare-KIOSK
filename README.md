#  MediKiosk – Smart Medical Kiosk

**A Smart Healthcare Monitoring and Assistance System for Campus Students**

##  About the Project

MediKiosk is a web-based healthcare monitoring and assistance platform developed as part of our **EPICS (Engineering Projects in Community Service)** project at VIT Bhopal University.

The project aims to make basic healthcare services more accessible to students by providing a centralized platform for health monitoring, medical record management, health recommendations, and emergency assistance.

Through a user-friendly interface, students can access their health information, monitor basic health parameters, view previous health records, and access emergency support.

## Problem Statement

Students living on campus may face difficulties accessing basic health monitoring facilities and maintaining their health records.

MediKiosk aims to address this problem by providing a centralized digital platform that simplifies basic health monitoring and improves access to healthcare assistance within the campus environment.

##  Key Features

- **Student Authentication:** Login and access to the healthcare platform.
- **Health Monitoring:** View basic health parameters such as heart rate, body temperature, SpO2, and BMI.
- **Health History:** Access previously recorded health sessions and readings.
- **Student Profile:** Manage and view personal and academic information.
- **Health Reports:** View health summaries and monitoring information.
- **Health Recommendations:** Receive basic recommendations based on recorded health parameters.
- **Emergency Assistance:** Access emergency support information and submit emergency requests.
- **Dashboard:** Centralized interface to navigate different healthcare services.

##  Technology Stack

| Technology | Purpose |
|---|---|
| HTML5 | Webpage structure |
| CSS3 | Styling and responsive design |
| JavaScript | Frontend functionality |
| Python | Backend programming |
| Flask | Backend API framework |
| MySQL | Database management |

##  System Architecture

The application follows a client-server architecture.

1. **Frontend:** HTML, CSS, and JavaScript provide the user interface.
2. **Backend:** Python Flask processes requests and handles application logic.
3. **Database:** MySQL stores student information, login credentials, health sessions, vital readings, and emergency logs.

**Application Workflow:**

User → Frontend → Flask Backend → MySQL Database

##  Project Structure

```text
EPICS/
│
├── index.html
├── home2.html
├── monitoring.html
├── history.html
├── profile.html
├── report.html
├── emergency.html
├── recommendation.html
├── about.html
│
├── server_backend/
│   ├── app.py
│   └── db.py
│
└── README.md
```

##  Installation and Setup

### Prerequisites

- Python 3.x
- MySQL Server
- Git
- A modern web browser

### 1. Clone the Repository

```bash
git clone [https://github.com/xS-5699/EPICS.git
](https://github.com/Nishant-Kumar-Saini/EPICS-Healthcare-KIOSK)```

### 2. Navigate to the Project Directory

```bash
cd EPICS
```

### 3. Install Python Dependencies

Install the dependencies specified by the project. For example:

```bash
pip install flask mysql-connector-python
```

Install any additional packages required by the backend.

### 4. Configure the Database

- Start your MySQL server.
- Create the database named `hostel_health_kiosk`.
- Configure the database connection details in `server_backend/db.py`.
- Create the required tables and insert the necessary records.

### 5. Run the Backend

```bash
python server_backend/app.py
```

### 6. Launch the Application

Open the frontend entry page (`index.html`) in your web browser after configuring the backend connection.

##  Future Enhancements

- Integration with physical health monitoring sensors.
- Real-time health parameter monitoring.
- Improved authentication and data security.
- Advanced health analytics and visualization.
- Integration with campus medical facilities.
- Enhanced emergency notification system.
- More comprehensive health recommendation capabilities.

##  Disclaimer

MediKiosk is an academic project intended for basic health monitoring and educational purposes. It is not a replacement for professional medical diagnosis, treatment, or emergency medical services.

Health readings and recommendations should not be used as the sole basis for medical decisions.

##  Project Team

**Developed by:** EPICS Project Group

**Institution:** VIT Bhopal University

**Academic Year:** 2026–2027

### Team Members

- Nishant Kumar            24BCE11459
- Kartikeya Agarwal        24BCE10375
- Pal Khare                24BCE111214
- Sharvari Bhimte          24BCE10102
- Kunal Malviya            24BEC10094
- Lakshyita Mehendiratta   24BAI10831

##  Project Information

- **Project:** MediKiosk – Smart Medical Kiosk
- **Course:** EPICS (Engineering Projects in Community Service)
- **Institution:** VIT Bhopal University
- **Repository:** [GitHub Repository](https://github.com/Nishant-Kumar-Saini/EPICS-Healthcare-KIOSK)

---

If you find this project interesting, feel free to explore the repository!
