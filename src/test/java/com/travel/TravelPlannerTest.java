package com.travel;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

class TravelPlannerTest {
    private final TravelPlanner planner = new TravelPlanner();

    @Test
    void shouldListSevenDestinations() {
        assertEquals(7, planner.getDestinations().size());
    }

    @Test
    void shouldFindDestinationWithoutCaseSensitivity() {
        assertEquals("Goa", planner.findDestination("goa").getName());
    }

    @Test
    void shouldFindTheTwoNewSampleDestinations() {
        assertEquals("Back Bhaiiii", planner.findDestination("back bhaiiii").getName());
        assertEquals("Venu Bhaii", planner.findDestination("venu bhaii").getName());
    }

    @Test
    void shouldReturnNullForUnknownDestination() {
        assertNull(planner.findDestination("London"));
    }

    @Test
    void shouldCalculateTripCost() {
        assertEquals(7500, planner.calculateTripCost("Goa", 3));
    }

    @Test
    void shouldCalculateCostForNewDestinations() {
        assertEquals(5000, planner.calculateTripCost("Back Bhaiiii", 2));
        assertEquals(9000, planner.calculateTripCost("Venu Bhaii", 3));
    }

    @Test
    void shouldRejectZeroDays() {
        assertThrows(IllegalArgumentException.class,
                () -> planner.calculateTripCost("Goa", 0));
    }

    @Test
    void shouldRejectUnknownDestinationForCostCalculation() {
        assertThrows(IllegalArgumentException.class,
                () -> planner.calculateTripCost("London", 3));
    }
}