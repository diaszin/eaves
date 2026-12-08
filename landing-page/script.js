const appBase = document.documentElement.dataset.appBase ?? "";

document.querySelectorAll("[data-app-route]").forEach((link) => {
  const route = link.dataset.appRoute;
  if (route) {
    link.href = `${appBase.replace(/\/$/, "")}${route}`;
  }
});

const menuToggle = document.querySelector(".menu-toggle");
const navigation = document.querySelector(".navigation");

if (menuToggle instanceof HTMLButtonElement && navigation instanceof HTMLElement) {
  menuToggle.addEventListener("click", () => {
    const isOpen = menuToggle.getAttribute("aria-expanded") === "true";
    menuToggle.setAttribute("aria-expanded", String(!isOpen));
    menuToggle.setAttribute("aria-label", isOpen ? "Abrir menu" : "Fechar menu");
    navigation.classList.toggle("is-open", !isOpen);
  });

  navigation.addEventListener("click", (event) => {
    if (event.target instanceof HTMLAnchorElement && window.matchMedia("(max-width: 680px)").matches) {
      menuToggle.setAttribute("aria-expanded", "false");
      menuToggle.setAttribute("aria-label", "Abrir menu");
      navigation.classList.remove("is-open");
    }
  });
}

const currentYear = document.querySelector("#current-year");
if (currentYear) {
  currentYear.textContent = String(new Date().getFullYear());
}

const moodOptions = document.querySelectorAll(".mood-option");
const phoneCard = document.querySelector(".phone-card");

const moods = {
  nublado: { bg: "#e8eef7", accent: "#4a6b8a", blobA: "#cfddea", blobB: "#e6eef5" },
  neutro: { bg: "#f1eef6", accent: "#6b5f86", blobA: "#ded8e8", blobB: "#efebf5" },
  bem: { bg: "#efe7f5", accent: "#65487a", blobA: "#e1d3eb", blobB: "#f5e1ef" },
  animado: { bg: "#ffeef4", accent: "#c2467f", blobA: "#f8d3e2", blobB: "#ffe6f0" },
  otimo: { bg: "#fff6e0", accent: "#b07a1f", blobA: "#f9e3a9", blobB: "#fff3d4" }
};

const heroArt = document.querySelector(".hero-art");

function selectMood(option) {
  const mood = moods[option.dataset.mood];
  moodOptions.forEach((item) => {
    item.setAttribute("aria-pressed", String(item === option));
  });
  if (mood) {
    if (phoneCard) {
      phoneCard.style.setProperty("--mood-bg", mood.bg);
      phoneCard.style.setProperty("--mood-accent", mood.accent);
    }
    if (heroArt) {
      heroArt.style.setProperty("--blob-a", mood.blobA);
      heroArt.style.setProperty("--blob-b", mood.blobB);
      heroArt.classList.add("has-mood");
    }
  }
}

moodOptions.forEach((option) => {
  option.addEventListener("click", () => selectMood(option));
});

const selectedMood = document.querySelector('.mood-option[aria-pressed="true"]');
if (selectedMood) selectMood(selectedMood);
