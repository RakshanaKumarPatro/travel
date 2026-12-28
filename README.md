# Travel Planner Web Application

A beginner-friendly Java web application that estimates trip costs. It is packaged as a WAR and designed for Apache Tomcat 9.

## Features

- Browser-based travel planner form.
- Five sample destinations: Goa, Manali, Jaipur, Kerala and Singapore.
- Calculates estimated trip cost from the selected destination and number of days.
- Validates invalid input.
- Includes JUnit 5 unit tests.

> Daily costs are sample values for learning. They are not live travel prices.

## Technologies

- Java 17
- Maven
- Java Servlet 4.0 (`javax.servlet`)
- JSP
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
│   │       └── WEB-INF/web.xml
│   └── test/java/com/travel/
│       └── TravelPlannerTest.java
└── .gitignore
```

## Build the WAR

Install Java 17 and Maven, then run:

```bash
mvn clean install
```

The generated file is:

```text
target/travel.war
```

The Servlet API dependency has Maven scope `provided` because Tomcat 9 supplies the Servlet API at runtime.

## Deploy to Tomcat 9

1. Make sure Tomcat 9 is running.
2. Copy `target/travel.war` into Tomcat's `webapps` directory.
3. Tomcat will deploy the WAR (when automatic deployment is enabled).
4. Open:

```text
http://YOUR_SERVER_PUBLIC_IP:8080/travel/
```

For example, when testing on the same machine, use `http://localhost:8080/travel/`.

## Jenkins Freestyle configuration

1. Create or update a Freestyle project.
2. Under **Source Code Management → Git**, use:
   `https://github.com/RakshanaKumarPatro/travel.git`
3. Set branch specifier to `*/main`.
4. Add **Invoke top-level Maven targets**.
5. Enter goals:

   ```text
   clean install
   ```

6. Add **Publish JUnit test result report** with:

   ```text
   target/surefire-reports/*.xml
   ```

7. After a successful build, deploy `target/travel.war` to the Tomcat 9 server.

The Jenkins agent needs a compatible JDK and Maven installation. For automatic deployment, configure a separate deployment step and credentials securely; do not put passwords directly in source code.

## Learning points

- Maven WAR packaging.
- Servlet request handling with `javax.servlet`.
- JSP pages and HTML forms.
- Unit testing with JUnit.
- Jenkins Freestyle build and test.
- Deploying a WAR to Apache Tomcat 9.
