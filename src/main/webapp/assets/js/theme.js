(() => {
  const root = document.documentElement;
  const savedTheme = localStorage.getItem("travel-theme");
  if (savedTheme === "dark") root.setAttribute("data-theme", "dark");

  document.addEventListener("DOMContentLoaded", () => {
    document.body.id = document.body.id || "top";
    const topLink = document.createElement("a");
    topLink.className = "back-to-top";
    topLink.href = "#top";
    topLink.setAttribute("aria-label", "Back to top");
    topLink.title = "Back to top";
    topLink.textContent = "↑";
    document.body.appendChild(topLink);
    topLink.addEventListener("click", (event) => {
      event.preventDefault();
      window.scrollTo({ top: 0, behavior: "smooth" });
    });
    const toggle = document.querySelector("[data-theme-toggle]");
    if (!toggle) return;
    const updateLabel = () => {
      toggle.textContent = root.getAttribute("data-theme") === "dark" ? "☀ Light mode" : "🌙 Dark mode";
    };
    updateLabel();
    toggle.addEventListener("click", () => {
      const dark = root.getAttribute("data-theme") !== "dark";
      if (dark) root.setAttribute("data-theme", "dark");
      else root.removeAttribute("data-theme");
      localStorage.setItem("travel-theme", dark ? "dark" : "light");
      updateLabel();
    });
  });
})();