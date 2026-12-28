# Travel Planner

A beginner-friendly Java console application that helps users estimate the cost of a trip to a sample destination.

## Features

- Lists five sample travel destinations.
- Finds a destination by name (case-insensitive).
- Calculates an estimated trip cost from the number of days.
- Includes JUnit 5 unit tests.

> The daily costs are sample values for learning purposes. They are not live travel prices.

## Technologies

- Java 17
- Maven
- JUnit 5
- Jenkins Freestyle project (for CI practice)

## Project structure

```text
travel/
├── pom.xml
├── src/
│   ├── main/java/com/travel/
│   │   ├── App.java
│   │   ├── Destination.java
│   │   └── TravelPlanner.java
│   └── test/java/com/travel/
│       └── TravelPlannerTest.java
└── .gitignore
```

## Build and test locally

Make sure Java 17 and Maven are installed.

```bash
mvn clean test package
```

To run the application after building:

```bash
java -cp target/classes com.travel.App Goa 3
```

You can replace `Goa` and `3` with another listed destination and trip duration. For interactive input, run:

```bash
java -cp target/classes com.travel.App
```

## Jenkins Freestyle job

1. Create a **Freestyle project** in Jenkins.
2. Under **Source Code Management**, select **Git**.
3. Repository URL: `https://github.com/RakshanaKumarPatro/travel.git`
4. Branch specifier: `*/main` (adjust if your repository uses another default branch).
5. Under **Build Steps**, add **Invoke top-level Maven targets**.
6. Select your configured Maven installation and enter these goals:

   ```text
   clean test package
   ```

7. Add the post-build action **Publish JUnit test result report** and use:

   ```text
   target/surefire-reports/*.xml
   ```

The Jenkins agent must have a compatible JDK 17 installation and Maven configured in **Manage Jenkins → Tools**.

## What this project helps you practise

- Maven project structure and the `pom.xml` file.
- Maven dependency management.
- Running unit tests with JUnit.
- Maven build lifecycle: clean, test, and package.
- Connecting a GitHub repository to a Jenkins Freestyle job.
- Reading Jenkins console output and test reports.
