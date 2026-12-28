# Travel Planner Web Application

A beginner-friendly Java web application for exploring sample destinations and estimating trip costs. Packaged as a WAR for Apache Tomcat 9.

## Features

- Home page with popular destination cards.
- Destinations page with seven places: Goa, Manali, Jaipur, Kerala, Singapore, Back Bhaiiii and Venu Bhaii.
- Individual destination detail pages with cover photos and sample daily budgets.
- Dark/light theme toggle; the selected theme is saved in browser local storage.
- Trip cost calculator with input validation.
- Responsive layout for desktop and mobile.
- JUnit 5 unit tests.

> Destination descriptions, images and daily costs are for this learning project. Prices are not live travel quotes. Back Bhaiiii and Venu Bhaii are fun sample destination labels.

## Technologies

- Java 17 source/target (can be built using JDK 21)
- Maven
- Java Servlet 4.0 (`javax.servlet`)
- JSP
- HTML, CSS and JavaScript
- JUnit 5
- Apache Tomcat 9
- Jenkins Freestyle

## Project structure

```text
travel/
├── pom.xml
├── src/
│   ├── main/
│   │   ├── java/com/travel/
│   │   │   ├── App.java
│   │   │   ├── Destination.java
│   │   │   ├── TravelPlanner.java
│   │   │   └── TravelServlet.java
│   │   └── webapp/
│   │       ├── index.jsp
│   │       ├── destinations.jsp
│   │       ├── destination.jsp
│   │       ├── about.jsp
│   │       ├── assets/css/style.css
│   │       ├── assets/js/theme.js
│   │       └── WEB-INF/web.xml
│   └── test/java/com/travel/
│       └── TravelPlannerTest.java
└── .gitignore
```

## Build the WAR

Install a JDK (21 is fine; the project compiles to Java 17 bytecode) and Maven, then run:

```bash
mvn clean install
```

The generated WAR is `target/travel.war`.

The Servlet API dependency has Maven scope `provided` because Tomcat 9 supplies the Servlet API at runtime.

## Deploy to Tomcat 9

1. Make sure Tomcat 9 is running.
2. Copy `target/travel.war` into Tomcat's `webapps` directory.
3. Tomcat deploys the WAR when automatic deployment is enabled.
4. Open `http://YOUR_SERVER_PUBLIC_IP:8080/travel/`.

## Jenkins Freestyle configuration

1. Git repository: `https://github.com/RakshanaKumarPatro/travel.git`
2. Branch: `*/main`
3. Maven goals: `clean install`
4. JUnit report pattern: `target/surefire-reports/*.xml`
5. After a successful build, deploy `target/travel.war` to the Tomcat 9 server.

If a GitHub webhook is configured to trigger Jenkins, each push to the configured branch can start a new build. Confirm the webhook delivery and Jenkins build history after pushing.

## Learning points

- GitHub source control and webhooks.
- Maven WAR packaging and JUnit tests.
- Servlet request handling and JSP pages.
- Responsive CSS and browser local storage.
- Jenkins CI and deployment to a separate Tomcat server.
