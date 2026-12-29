<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>Destinations | Travel Planner</title><link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css?v=20261230-rakshan-v2"><script defer src="${pageContext.request.contextPath}/assets/js/theme.js?v=20261230-rakshan-v2"></script></head>
<body><nav class="navbar"><a class="brand" href="index.jsp">✈ Travel Planner</a><div class="nav-links"><a href="index.jsp">Home</a><a class="active" href="destinations.jsp">Destinations</a><a href="about.jsp">About</a><button class="theme-toggle" data-theme-toggle type="button">🌙 Dark mode</button></div></nav>
<header class="hero"><div class="container"><h1>Find a place you'll love.</h1><p>Browse our sample destinations. Select any card to see more details and calculate an estimated trip budget.</p></div></header>
<main class="section container"><div class="section-heading"><div><h2>All destinations</h2><p>Seven places to start exploring.</p></div></div>
<div class="destination-tools">
  <input id="destination-search" type="search" placeholder="Search destinations..." aria-label="Search destinations">
  <span class="destination-count" id="destination-count" aria-live="polite">Showing 7 destinations</span>
</div>
<div class="grid" id="destination-grid">
<article class="place-card"><img src="https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?auto=format&amp;fit=crop&amp;w=900&amp;q=80" alt="Goa beach"><div class="place-card-content"><h3>Goa, India</h3><p>Beaches, Portuguese heritage and relaxed coastal life.</p><div class="card-bottom"><span class="price">₹2,500 / day</span><a class="btn" href="destination.jsp?place=Goa">View place</a></div></div></article>
<article class="place-card"><img src="https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?auto=format&amp;fit=crop&amp;w=900&amp;q=80" alt="Manali mountains"><div class="place-card-content"><h3>Manali, India</h3><p>Himalayan scenery, mountain roads and adventure.</p><div class="card-bottom"><span class="price">₹3,000 / day</span><a class="btn" href="destination.jsp?place=Manali">View place</a></div></div></article>
<article class="place-card"><img src="https://images.unsplash.com/photo-1599661046827-dacff0c0f09a?auto=format&amp;fit=crop&amp;w=900&amp;q=80" alt="Jaipur palace"><div class="place-card-content"><h3>Jaipur, India</h3><p>Historic forts, royal architecture and local markets.</p><div class="card-bottom"><span class="price">₹2,200 / day</span><a class="btn" href="destination.jsp?place=Jaipur">View place</a></div></div></article>
<article class="place-card"><img src="https://images.unsplash.com/photo-1602216056096-3b40cc0c9944?auto=format&amp;fit=crop&amp;w=900&amp;q=80" alt="Kerala backwaters"><div class="place-card-content"><h3>Kerala, India</h3><p>Backwaters, green hills and peaceful nature.</p><div class="card-bottom"><span class="price">₹2,800 / day</span><a class="btn" href="destination.jsp?place=Kerala">View place</a></div></div></article>
<article class="place-card"><img src="https://images.unsplash.com/photo-1525625293386-3f8f99389edd?auto=format&amp;fit=crop&amp;w=900&amp;q=80" alt="Singapore skyline"><div class="place-card-content"><h3>Singapore</h3><p>Modern skyline, gardens and diverse food.</p><div class="card-bottom"><span class="price">₹7,500 / day</span><a class="btn" href="destination.jsp?place=Singapore">View place</a></div></div></article>
<article class="place-card"><img src="https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&amp;fit=crop&amp;w=900&amp;q=80" alt="Scenic coastal travel landscape"><div class="place-card-content"><h3>Back Bhaiiii</h3><p>A fun travel pick with scenic views and a little adventure.</p><div class="card-bottom"><span class="price">₹2,500 / day</span><a class="btn" href="destination.jsp?place=Back%20Bhaiiii">View place</a></div></div></article>
<article class="place-card"><img src="https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&amp;fit=crop&amp;w=900&amp;q=80" alt="Beautiful mountain lake landscape"><div class="place-card-content"><h3>Venu Bhaii</h3><p>A relaxed getaway surrounded by beautiful nature.</p><div class="card-bottom"><span class="price">₹3,000 / day</span><a class="btn" href="destination.jsp?place=Venu%20Bhaii">View place</a></div></div></article>
</div><p class="note">All images are loaded from Unsplash. Daily costs are sample learning estimates, not live prices.</p></main>
<script>
  (() => {
    const search = document.getElementById("destination-search");
    const grid = document.getElementById("destination-grid");
    const count = document.getElementById("destination-count");
    if (!search || !grid || !count) return;
    const cards = Array.from(grid.querySelectorAll(".place-card"));
    const filterCards = () => {
      const query = search.value.trim().toLowerCase();
      let visible = 0;
      cards.forEach((card) => {
        const matches = card.textContent.toLowerCase().includes(query);
        card.hidden = !matches;
        if (matches) visible++;
      });
      count.textContent = "Showing " + visible + " of " + cards.length + " destinations";
    };
    search.addEventListener("input", filterCards);
  })();
</script>
<footer class="footer">Travel Planner · Explore more, plan better · Built by Rakshan</footer></body></html>