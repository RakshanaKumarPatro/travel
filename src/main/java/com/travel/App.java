package com.travel;

import java.util.Scanner;

public class App {
    public static void main(String[] args) {
        TravelPlanner planner = new TravelPlanner();

        System.out.println("=================================");
        System.out.println("       TRAVEL PLANNER");
        System.out.println("=================================");
        System.out.println("Available destinations:");
        planner.getDestinations().forEach(System.out::println);

        String destinationName;
        int days;

        if (args.length >= 2) {
            destinationName = args[0];
            try {
                days = Integer.parseInt(args[1]);
            } catch (NumberFormatException exception) {
                System.out.println("Please provide the number of days as a whole number.");
                return;
            }
        } else {
            try (Scanner scanner = new Scanner(System.in)) {
                System.out.print("\nEnter a destination name: ");
                destinationName = scanner.nextLine();
                System.out.print("Enter number of days: ");
                if (!scanner.hasNextInt()) {
                    System.out.println("Please enter a valid whole number of days.");
                    return;
                }
                days = scanner.nextInt();
            }
        }

        try {
            int totalCost = planner.calculateTripCost(destinationName, days);
            System.out.println("\nTrip summary");
            System.out.println("Destination: " + planner.findDestination(destinationName).getName());
            System.out.println("Duration: " + days + " days");
            System.out.println("Estimated total: ₹" + totalCost);
            System.out.println("Have a great trip!");
        } catch (IllegalArgumentException exception) {
            System.out.println("Error: " + exception.getMessage());
        }
    }
}