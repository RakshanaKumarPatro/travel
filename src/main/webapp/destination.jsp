<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
String place = request.getParameter("place");
String country = "India";
String description = "";
String image = "";
String cost = "";
switch (place == null ? "" : place) {
  case "Goa": description = "Discover golden beaches, historic churches, colourful markets and fresh coastal food."; image = "https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?auto=format&fit=crop&w=1200&q=85"; cost = "2500"; break;
  case "Manali": description = "Enjoy Himalayan mountain views, pine forests, riverside walks and adventure activities."; image = "https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?auto=format&fit=crop&w=1200&q=85"; cost = "3000"; break;
  case "Jaipur": description = "Explore Rajasthan's Pink City, royal palaces, historic forts and traditional markets."; image = "https://images.unsplash.com/photo-1599661046827-dacff0c0f09a?auto=format&fit=crop&w=1200&q=85"; cost = "2200"; break;
  case "Kerala": description = "Experience peaceful backwaters, lush green landscapes, hill stations and local cuisine."; image = "https://images.unsplash.com/photo-1602216056096-3b40cc0c9944?auto=format&fit=crop&w=1200&q=85"; cost = "2800"; break;
  case "Singapore": country = "Singapore"; description = "See the futuristic skyline, beautiful gardens, waterfront attractions and vibrant food districts."; image = "https://images.unsplash.com/photo-1525625293386-3f8f99389edd?auto=format&fit=crop&w=1200&q=85"; cost = "7500"; break;
  case "Back Bhaiiii": description = "A fun sample getaway with scenic landscapes, open roads and plenty of photo stops."; image = "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1200&q=85"; cost = "2500"; break;
  case "Venu Bhaii": description = "A peaceful sample escape with beautiful mountain scenery and a relaxing atmosphere."; image = "https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=1200&q=85"; cost = "3000"; break;
  default: place = null;
}
%>
<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title><%= place == null ? "Destination not found" : place %> | Travel Planner</title><link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css?v=20261230-rakshan-v2"><script defer src="${pageContext.request.contextPath}/assets/js/theme.js?v=20261230-rakshan-v2"></script></head>
<body><nav class="navbar"><a class="brand" href="index.jsp">✈ Travel Planner</a><div class="nav-links"><a href="index.jsp">Home</a><a class="active" href="destinations.jsp">Destinations</a><a href="about.jsp">About</a><button class="theme-toggle" data-theme-toggle type="button">🌙 Dark mode</button></div></nav>
<main class="container">
<% if (place == null) { %><section class="section"><div class="panel"><h1>Destination not found</h1><p class="muted">Please choose a destination from our list.</p><a class="btn" href="destinations.jsp">Browse destinations</a></div></section>
<% } else { %>
<section class="detail-layout"><img class="detail-image" src="<%= image %>" alt="<%= place %>"><div class="detail-copy"><p class="price">DESTINATION GUIDE</p><h1><%= place %></h1><p><%= country %></p><p><%= description %></p><p class="total">₹<%= cost %> / day</p><p class="muted">Sample estimated daily budget for this learning project.</p><a class="btn" href="#trip-form">Plan this trip</a></div></section>
<section class="section"><div class="panel" id="trip-form"><h2>Plan your <%= place %> trip</h2><p class="muted">Choose how many days you want to stay. We'll calculate a sample budget.</p><form method="post" action="${pageContext.request.contextPath}/plan" class="form-grid"><input type="hidden" name="destination" value="<%= place %>"><div><label for="days">Number of days</label><input id="days" name="days" type="number" min="1" max="365" placeholder="Example: 3" required></div><div><label>Estimated cost per day</label><input value="₹<%= cost %>" readonly></div><button class="btn" type="submit">Calculate trip cost</button></form></div></section>
<% } %></main><footer class="footer"><a href="destinations.jsp">← Back to all destinations · Built by Rakshan</a></footer></body></html>