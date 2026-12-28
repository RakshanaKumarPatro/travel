<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Travel Planner</title>
    <style>
        * { box-sizing: border-box; }
        body {
            margin: 0; min-height: 100vh; font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #dbeafe, #ecfeff);
            color: #172554; display: flex; align-items: center; justify-content: center;
            padding: 24px;
        }
        .container {
            width: 100%; max-width: 620px; background: white; padding: 34px;
            border-radius: 18px; box-shadow: 0 16px 45px rgba(15, 23, 42, .12);
        }
        h1 { margin: 0 0 8px; color: #1d4ed8; }
        .subtitle { color: #64748b; margin: 0 0 26px; }
        label { display: block; font-weight: bold; margin: 16px 0 8px; }
        select, input {
            width: 100%; padding: 13px; border: 1px solid #cbd5e1;
            border-radius: 9px; font-size: 16px;
        }
        button {
            width: 100%; margin-top: 22px; padding: 14px; border: 0;
            border-radius: 9px; background: #2563eb; color: white;
            font-size: 16px; font-weight: bold; cursor: pointer;
        }
        button:hover { background: #1d4ed8; }
        .result, .error { margin-top: 24px; padding: 18px; border-radius: 10px; }
        .result { background: #eff6ff; border: 1px solid #bfdbfe; }
        .error { background: #fef2f2; color: #b91c1c; }
        .total { font-size: 28px; font-weight: bold; color: #1d4ed8; }
        .note { margin-top: 22px; font-size: 12px; color: #64748b; }
    </style>
</head>
<body>
<main class="container">
    <h1>✈ Travel Planner</h1>
    <p class="subtitle">Plan your next trip and estimate your budget.</p>

    <form method="post" action="${pageContext.request.contextPath}/plan">
        <label for="destination">Choose your destination</label>
        <select id="destination" name="destination" required>
            <option value="Goa">Goa - India (₹2,500/day)</option>
            <option value="Manali">Manali - India (₹3,000/day)</option>
            <option value="Jaipur">Jaipur - India (₹2,200/day)</option>
            <option value="Kerala">Kerala - India (₹2,800/day)</option>
            <option value="Singapore">Singapore (₹7,500/day)</option>
        </select>

        <label for="days">Number of days</label>
        <input id="days" name="days" type="number" min="1" max="365"
               placeholder="Example: 3" required>

        <button type="submit">Calculate trip cost</button>
    </form>

    <% if (request.getAttribute("totalCost") != null) { %>
    <section class="result">
        <h2>Your trip estimate</h2>
        <p><strong>Destination:</strong> ${destinationName}, ${country}</p>
        <p><strong>Duration:</strong> ${days} days</p>
        <p><strong>Estimated per day:</strong> ₹${dailyCost}</p>
        <p class="total">Total: ₹${totalCost}</p>
    </section>
    <% } %>

    <% if (request.getAttribute("error") != null) { %>
    <div class="error">${error}</div>
    <% } %>

    <p class="note">Costs are sample estimates for this learning project, not live travel prices.</p>
</main>
</body>
</html>