package com.travel;

public class Destination {
    private final String name;
    private final String country;
    private final int dailyCost;

    public Destination(String name, String country, int dailyCost) {
        if (name == null || name.isBlank()) {
            throw new IllegalArgumentException("Destination name cannot be empty.");
        }
        if (country == null || country.isBlank()) {
            throw new IllegalArgumentException("Country cannot be empty.");
        }
        if (dailyCost < 0) {
            throw new IllegalArgumentException("Daily cost cannot be negative.");
        }
        this.name = name;
        this.country = country;
        this.dailyCost = dailyCost;
    }

    public String getName() {
        return name;
    }

    public String getCountry() {
        return country;
    }

    public int getDailyCost() {
        return dailyCost;
    }

    @Override
    public String toString() {
        return name + ", " + country + " - estimated ₹" + dailyCost + " per day";
    }
}