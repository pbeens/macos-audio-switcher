/*
  Theme switching per DESIGN.md:
  - first load follows prefers-color-scheme unless the visitor saved a choice
  - the toggle stores the choice in localStorage
  - the toggle's accessible name and aria-pressed reflect the current mode
  Load this in <head> (not deferred) so the theme is set before first paint.
*/
(function () {
  var KEY = "theme";
  var root = document.documentElement;

  function saved() {
    try { return localStorage.getItem(KEY); } catch (e) { return null; }
  }

  function preferred() {
    var choice = saved();
    if (choice === "light" || choice === "dark") return choice;
    return window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light";
  }

  function apply(theme) {
    root.setAttribute("data-theme", theme);
    var button = document.querySelector("[data-theme-toggle]");
    if (!button) return;
    var dark = theme === "dark";
    button.setAttribute("aria-pressed", String(dark));
    button.setAttribute("aria-label", dark ? "Switch to light theme" : "Switch to dark theme");
    var label = button.querySelector(".label");
    if (label) label.textContent = dark ? "Light" : "Dark";
  }

  apply(preferred());

  document.addEventListener("DOMContentLoaded", function () {
    apply(root.getAttribute("data-theme"));
    var button = document.querySelector("[data-theme-toggle]");
    if (button) {
      button.addEventListener("click", function () {
        var next = root.getAttribute("data-theme") === "dark" ? "light" : "dark";
        try { localStorage.setItem(KEY, next); } catch (e) { /* storage unavailable */ }
        apply(next);
      });
    }
  });

  // Follow OS changes until the visitor makes an explicit choice.
  window.matchMedia("(prefers-color-scheme: dark)").addEventListener("change", function () {
    if (!saved()) apply(preferred());
  });
})();
