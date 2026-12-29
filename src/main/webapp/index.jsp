<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Travel Planner | Discover your next trip</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css?v=20261230-rakshan-v2">
  <script defer src="${pageContext.request.contextPath}/assets/js/theme.js?v=20261230-rakshan-v2"></script>
</head>
<body>
<nav class="navbar">
  <a class="brand" href="index.jsp">✈ Travel Planner</a>
  <div class="nav-links">
    <a class="active" href="index.jsp">Home</a><a href="destinations.jsp">Destinations</a><a href="about.jsp">About</a>
    <button class="theme-toggle" data-theme-toggle type="button">🌙 Dark mode</button>
  </div>
</nav>
<header class="hero">
  <div class="container">
    <h1>Your next adventure starts here.</h1>
    <p>Explore beautiful places, discover your next destination and estimate your trip budget in a few clicks.</p>
    <div class="hero-actions"><a class="btn btn-light" href="destinations.jsp">Explore destinations</a><a class="btn" href="#planner">Plan a trip</a></div>
  </div>
</header>
<section class="first-booking-offer" aria-label="First booking special offer">
  <div class="offer-inner">
    <div class="offer-copy">
      <span class="offer-eyebrow">✦ A LITTLE SOMETHING FOR YOUR FIRST TRIP</span>
      <h2>Your first adventure comes with <span>50% OFF</span></h2>
      <p>Make that dream getaway happen. Enjoy an exclusive <strong>50% discount on your first booking</strong> with Travel Planner.</p>
      <a class="offer-cta" href="destinations.jsp">Explore destinations <span aria-hidden="true">→</span></a>
      <small class="offer-note">First booking offer · Sample promotion for this demo project</small>
    </div>
    <div class="offer-stamp" aria-hidden="true"><span>YOUR FIRST</span><strong>50%</strong><span>ADVENTURE</span><em>OFF</em></div>
  </div>
</section>
<main>
  <section class="section container">
    <div class="section-heading"><div><h2>Popular destinations</h2><p>Pick a place to view its details and plan your trip.</p></div><a class="price" href="destinations.jsp">View all destinations →</a></div>
    <div class="grid">
      <article class="place-card"><img src="https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?auto=format&amp;fit=crop&amp;w=900&amp;q=80" alt="Goa beach"><div class="place-card-content"><h3>Goa</h3><p>Sunny beaches, forts and coastal food.</p><div class="card-bottom"><span class="price">₹2,500 / day</span><a class="btn" href="destination.jsp?place=Goa">Explore</a></div></div></article>
      <article class="place-card"><img src="https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?auto=format&amp;fit=crop&amp;w=900&amp;q=80" alt="Manali mountains"><div class="place-card-content"><h3>Manali</h3><p>Mountain views, snow and adventure.</p><div class="card-bottom"><span class="price">₹3,000 / day</span><a class="btn" href="destination.jsp?place=Manali">Explore</a></div></div></article>
      <article class="place-card"><img src="https://images.unsplash.com/photo-1599661046827-dacff0c0f09a?auto=format&amp;fit=crop&amp;w=900&amp;q=80" alt="Jaipur palace"><div class="place-card-content"><h3>Jaipur</h3><p>Palaces, colourful markets and history.</p><div class="card-bottom"><span class="price">₹2,200 / day</span><a class="btn" href="destination.jsp?place=Jaipur">Explore</a></div></div></article>
    </div>
  </section>
  <section class="section container" id="planner">
    <div class="section-heading"><div><h2>Quick trip calculator</h2><p>Choose a destination and estimate your budget.</p></div></div>
    <div class="panel">
      <form method="post" action="${pageContext.request.contextPath}/plan" class="form-grid">
        <div><label for="destination">Destination</label><select id="destination" name="destination" required><option value="Goa">Goa</option><option value="Manali">Manali</option><option value="Jaipur">Jaipur</option><option value="Kerala">Kerala</option><option value="Singapore">Singapore</option></select></div>
        <div><label for="days">Number of days</label><input id="days" name="days" type="number" min="1" max="365" placeholder="Example: 3" required></div>
        <button class="btn" type="submit">Calculate cost</button>
      </form>
      <% if (request.getAttribute("totalCost") != null) { %>
      <section class="result"><h3>Your trip estimate</h3><p><strong>Destination:</strong> ${destinationName}, ${country}</p><p><strong>Duration:</strong> ${days} days</p><p><strong>Estimated per day:</strong> ₹${dailyCost}</p><p class="total">Total: ₹${totalCost}</p></section>
      <% } %>
      <% if (request.getAttribute("error") != null) { %><div class="error">${error}</div><% } %>
      <p class="note">Costs are sample estimates for this learning project, not live travel prices.</p>
    </div>
  </section>
</main>
<footer class="footer">Built by Rakshan · Java, JSP, Maven and Tomcat 9</footer>
</body></html>