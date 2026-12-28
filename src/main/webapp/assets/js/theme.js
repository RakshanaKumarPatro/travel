(() => {
  const root = document.documentElement;
  const savedTheme = localStorage.getItem("travel-theme");
  if (savedTheme === "dark") root.setAttribute("data-theme", "dark");

  document.addEventListener("DOMContentLoaded", () => {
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