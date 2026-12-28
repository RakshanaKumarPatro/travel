package com.travel;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

class TravelPlannerTest {
    private final TravelPlanner planner = new TravelPlanner();

    @Test
    void shouldListFiveDestinations() {
        assertEquals(5, planner.getDestinations().size());
    }

    @Test
    void shouldFindDestinationWithoutCaseSensitivity() {
        assertEquals("Goa", planner.findDestination("goa").getName());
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