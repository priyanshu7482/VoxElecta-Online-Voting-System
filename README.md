# 🗳️ VoxElecta – Online Voting System

**VoxElecta** (Voice of the Elected) is a secure, web-based online voting system built using **Java Servlets**, **Hibernate ORM**, **JSP**, and **MySQL**. It allows voters to register (with mobile OTP verification), log in, cast a vote for their preferred candidate, and view live election results — while admins can manage the list of candidates through a separate admin panel.

---

## ✨ Features

- **Voter Registration with OTP Verification**
  - Two-step registration: form submission → OTP sent to mobile → verification → account created
  - OTP auto-expires after 5 minutes
- **Secure Login**
  - Passwords hashed using **BCrypt** (never stored in plain text)
- **One Person, One Vote**
  - Server-side checks ensure a voter can cast only one vote
- **Live Election Results**
  - Auto-refreshing results page with vote counts, percentages, rankings, and a pie chart (Chart.js)
  - Winner card with dynamic party flag background
- **Admin Panel**
  - Separate admin login (session-based)
  - Add candidates with photo upload (stored as `LONGBLOB` in DB)
  - Delete candidates
- **Responsive UI**
  - Built with Tailwind CSS for a clean, modern look across devices

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| Language | Java 11 |
| Web Layer | Jakarta EE 10 (Servlets, JSP, JSTL) |
| ORM | Hibernate 6.4 (Jakarta Persistence) |
| Database | MySQL 8 |
| Security | BCrypt (jBCrypt) for password hashing |
| OTP Service | Custom service (testing mode logs OTP to console; Fast2SMS-ready for production) |
| Frontend | JSP + Tailwind CSS + Chart.js |
| Build Tool | Maven |
| Server | Apache Tomcat (WAR deployment) |

---

## 📂 Project Structure

```
OnlineVoitingSys/
├── pom.xml
├── src/main/java/com/voting/
│   ├── model/        → Voter, Candidate, Vote (Hibernate entities)
│   ├── dao/          → VoterDAO, CandidateDAO, VoteDAO
│   ├── service/       → VotingService, OtpService (business logic)
│   ├── servlet/       → Login, Register, Vote, Results, Admin servlets
│   └── util/          → HibernateUtil (SessionFactory setup)
├── src/main/resources/
│   └── hibernate.cfg.xml   → DB connection & entity mappings
└── src/main/webapp/
    ├── index.jsp
    ├── jsp/            → login, register, otp-verify, vote, results, admin pages
    ├── images/         → party flags & assets
    └── WEB-INF/         → web.xml (servlet mappings)
```

---

## 🔗 Routes / Servlet Mappings

| URL | Servlet | Purpose |
|---|---|---|
| `/` | `index.jsp` | Landing page |
| `/register` | `RegisterServlet` | Voter registration (OTP based) |
| `/login` | `LoginServlet` | Voter login |
| `/logout` | `LogoutServlet` | Voter logout |
| `/vote` | `VoteServlet` | Cast vote |
| `/results` | `ResultServlet` | Live election results |
| `/admin-login` | `AdminLoginServlet` | Admin login |
| `/admin` | `AdminServlet` | Admin panel (add/delete candidates) |
| `/admin-logout` | `AdminLogoutServlet` | Admin logout |

---

## ⚙️ Prerequisites

- Java JDK 11+
- Apache Maven
- Apache Tomcat 10+ (Jakarta EE 10 compatible)
- MySQL 8

---

## 🚀 Setup & Installation

1. **Clone the repository**
   ```bash
   git clone <repo-url>
   cd OnlineVoitingSys
   ```

2. **Create the database**
   ```sql
   CREATE DATABASE election;
   ```
   Hibernate is configured with `hibernate.hbm2ddl.auto=update`, so tables (`voters`, `candidates`, `votes`) will be created automatically on first run.

3. **Configure database credentials**

   Edit `src/main/resources/hibernate.cfg.xml`:
   ```xml
   <property name="hibernate.connection.url">
       jdbc:mysql://localhost:3306/election?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
   </property>
   <property name="hibernate.connection.username">root</property>
   <property name="hibernate.connection.password">root</property>
   ```

4. **Build the project**
   ```bash
   mvn clean package
   ```

5. **Deploy**

   Deploy the generated `.war` file (from `target/`) to Apache Tomcat's `webapps/` folder, then start Tomcat.

6. **Access the app**
   - Voter side: `http://localhost:8080/OnlineVoitingSys-1.0-SNAPSHOT/`
   - Admin login: `http://localhost:8080/OnlineVoitingSys-1.0-SNAPSHOT/admin-login`

---

## 🔐 Admin Credentials (Default)

> ⚠️ Change these before deploying to production.

| Username | Password |
|---|---|
| `priyanshu` | `priyanshu@123` |

---

## 📱 OTP Service

The app currently runs in **Testing Mode** (`OtpService.java`) — OTPs are printed to the console instead of being sent via SMS. To enable real SMS delivery, set `TESTING_MODE = false` and add your **Fast2SMS** API key.

---

## 🚧 Future Improvements

- Migrate to Spring Boot (REST API) with a React + Vite frontend
- Add proper admin authentication (Spring Security / JWT)
- Add candidate vote analytics dashboard
- Email-based OTP as an alternative to SMS

---

## 👨‍💻 Developed By

**Priyanshu Kumar** — built as part of a Java Web Development academic project.
