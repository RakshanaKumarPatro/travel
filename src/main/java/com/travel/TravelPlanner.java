package com.travel;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class TravelPlanner {
    private final List<Destination> destinations = new ArrayList<>();

    public TravelPlanner() {
        destinations.add(new Destination("Goa", "India", 2500));
        destinations.add(new Destination("Manali", "India", 3000));
        destinations.add(new Destination("Jaipur", "India", 2200));
        destinations.add(new Destination("Kerala", "India", 2800));
        destinations.add(new Destination("Singapore", "Singapore", 7500));
        destinations.add(new Destination("Back Bhaiiii", "India", 2500));
        destinations.add(new Destination("Venu Bhaii", "India", 3000));
    }

    public List<Destination> getDestinations() {
        return Collections.unmodifiableList(destinations);
    }

    public Destination findDestination(String name) {
        if (name == null) {
            return null;
        }
        return destinations.stream()
                .filter(destination -> destination.getName().equalsIgnoreCase(name.trim()))
                .findFirst()
                .orElse(null);
    }

    public int calculateTripCost(String destinationName, int days) {
        if (days <= 0) {
            throw new IllegalArgumentException("Number of days must be greater than zero.");
        }
        Destination destination = findDestination(destinationName);
        if (destination == null) {
            throw new IllegalArgumentException("Destination not found: " + destinationName);
        }
        return destination.getDailyCost() * days;
    }
}