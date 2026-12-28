package com.travel;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class TravelServlet extends HttpServlet {
    private final TravelPlanner planner = new TravelPlanner();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String destinationName = request.getParameter("destination");
        String daysValue = request.getParameter("days");

        try {
            int days = Integer.parseInt(daysValue);
            int totalCost = planner.calculateTripCost(destinationName, days);
            Destination destination = planner.findDestination(destinationName);

            request.setAttribute("destinationName", destination.getName());
            request.setAttribute("country", destination.getCountry());
            request.setAttribute("days", days);
            request.setAttribute("dailyCost", destination.getDailyCost());
            request.setAttribute("totalCost", totalCost);
        } catch (NumberFormatException exception) {
            request.setAttribute("error", "Please enter a valid number of days.");
        } catch (IllegalArgumentException exception) {
            request.setAttribute("error", exception.getMessage());
        }

        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
}