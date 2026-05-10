// Live address autocomplete for the /adresy index page.
// Vanilla JS, no framework dependencies.
// Graceful no-op when .address-search is not present on the page.

(function () {
  "use strict";

  var DEBOUNCE_MS = 200;
  var MIN_CHARS   = 2;

  function init() {
    var wrapper  = document.querySelector(".address-search");
    if (!wrapper) return;

    var input    = document.getElementById("address-search-input");
    var hidden   = document.getElementById("testovaci_adresa_kod");
    var dropdown = document.getElementById("address-search-dropdown");
    var searchUrl = wrapper.dataset.searchUrl;
    if (!input || !hidden || !dropdown || !searchUrl) return;

    var debounceTimer = null;
    var activeIndex   = -1;
    var currentItems  = [];

    // --- Helpers ---

    function showDropdown() {
      dropdown.hidden = false;
      input.setAttribute("aria-expanded", "true");
    }

    function hideDropdown() {
      dropdown.hidden = true;
      input.setAttribute("aria-expanded", "false");
      activeIndex = -1;
      currentItems = [];
    }

    function setActive(index) {
      var items = dropdown.querySelectorAll("li");
      items.forEach(function (li, i) {
        if (i === index) {
          li.classList.add("address-search__item--active");
          li.setAttribute("aria-selected", "true");
          input.setAttribute("aria-activedescendant", li.id);
        } else {
          li.classList.remove("address-search__item--active");
          li.setAttribute("aria-selected", "false");
        }
      });
      activeIndex = index;
    }

    function selectItem(kod, label) {
      input.value  = label;
      hidden.value = kod;
      hideDropdown();
    }

    function renderResults(results) {
      dropdown.innerHTML = "";
      currentItems = results;

      if (results.length === 0) {
        hideDropdown();
        return;
      }

      results.forEach(function (item, i) {
        var li = document.createElement("li");
        li.className = "address-search__item";
        li.id = "address-search-item-" + i;
        li.setAttribute("role", "option");
        li.setAttribute("aria-selected", "false");
        li.dataset.kod = item.kod;
        li.textContent = item.label;

        li.addEventListener("mousedown", function (e) {
          // Use mousedown (fires before input blur) to capture the click.
          e.preventDefault();
          selectItem(item.kod, item.label);
        });

        dropdown.appendChild(li);
      });

      activeIndex = -1;
      showDropdown();
    }

    // --- Fetch ---

    function fetchSuggestions(q) {
      var url = searchUrl + (searchUrl.indexOf("?") >= 0 ? "&" : "?") + "q=" + encodeURIComponent(q);
      fetch(url, { headers: { "Accept": "application/json" } })
        .then(function (resp) {
          if (!resp.ok) throw new Error("HTTP " + resp.status);
          return resp.json();
        })
        .then(renderResults)
        .catch(function () { hideDropdown(); });
    }

    // --- Events ---

    input.addEventListener("input", function () {
      clearTimeout(debounceTimer);
      var q = input.value.trim();

      // Clear hidden code whenever user edits the text.
      hidden.value = "";

      if (q.length < MIN_CHARS) {
        hideDropdown();
        return;
      }

      debounceTimer = setTimeout(function () { fetchSuggestions(q); }, DEBOUNCE_MS);
    });

    input.addEventListener("keydown", function (e) {
      var items = dropdown.querySelectorAll("li");
      var count = items.length;

      if (dropdown.hidden || count === 0) return;

      switch (e.key) {
        case "ArrowDown":
          e.preventDefault();
          setActive(Math.min(activeIndex + 1, count - 1));
          break;

        case "ArrowUp":
          e.preventDefault();
          setActive(Math.max(activeIndex - 1, 0));
          break;

        case "Enter":
          if (activeIndex >= 0 && currentItems[activeIndex]) {
            e.preventDefault();
            var item = currentItems[activeIndex];
            selectItem(item.kod, item.label);
          }
          break;

        case "Escape":
          hideDropdown();
          break;
      }
    });

    input.addEventListener("blur", function () {
      // Small delay so mousedown on dropdown item fires first.
      setTimeout(hideDropdown, 150);
    });

    document.addEventListener("click", function (e) {
      if (!wrapper.contains(e.target)) {
        hideDropdown();
      }
    });
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", init);
  } else {
    init();
  }
}());
