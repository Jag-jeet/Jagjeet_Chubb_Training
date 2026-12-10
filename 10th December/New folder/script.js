
document.addEventListener("DOMContentLoaded", () => {
  // 1. Dark / Light Theme Toggle in Navigation Bar
  const nav = document.querySelector("header nav");
  if (nav) {
    const themeBtn = document.createElement("button");
    themeBtn.type = "button";
    themeBtn.className = "theme-toggle-btn";
    themeBtn.textContent = "Light Mode";

    const savedTheme = localStorage.getItem("portfolio-theme");
    if (savedTheme === "light") {
      document.body.classList.add("light-theme");
      themeBtn.textContent = "Dark Mode";
    }

    themeBtn.addEventListener("click", () => {
      const isLight = document.body.classList.toggle("light-theme");
      themeBtn.textContent = isLight ? "Dark Mode" : "Light Mode";
      localStorage.setItem("portfolio-theme", isLight ? "light" : "dark");
    });

    nav.appendChild(themeBtn);
  }

  // 2. Highlight Active Navigation Link on Scroll
  const sections = document.querySelectorAll("main section[id]");
  const navLinks = document.querySelectorAll("header nav a[href^='#']");

  const highlightNav = () => {
    let currentId = "";
    sections.forEach((sec) => {
      const top = sec.offsetTop - 140;
      if (window.scrollY >= top) {
        currentId = sec.getAttribute("id");
      }
    });

    navLinks.forEach((link) => {
      link.classList.toggle("active", link.getAttribute("href") === `#${currentId}`);
    });
  };

  window.addEventListener("scroll", highlightNav, { passive: true });
  highlightNav();

  // 3. Smooth Scroll Reveal for Sections & Cards
  const revealTargets = document.querySelectorAll("section, article");
  revealTargets.forEach((el) => el.classList.add("reveal"));

  const observer = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          entry.target.classList.add("visible");
          observer.unobserve(entry.target);
        }
      });
    },
    { threshold: 0.1 }
  );

  revealTargets.forEach((el) => observer.observe(el));

  // 4. One-Click Copy Button for Email in Contact Section
  const emailLink = document.querySelector("#contact a[href^='mailto:']");
  if (emailLink && emailLink.parentElement) {
    const copyBtn = document.createElement("button");
    copyBtn.type = "button";
    copyBtn.className = "copy-btn";
    copyBtn.textContent = "Copy";

    copyBtn.addEventListener("click", async () => {
      const emailText = emailLink.textContent.trim();
      try {
        await navigator.clipboard.writeText(emailText);
        copyBtn.textContent = "Copied!";
        setTimeout(() => {
          copyBtn.textContent = "Copy";
        }, 2000);
      } catch {
        copyBtn.textContent = "Error";
      }
    });

    emailLink.parentElement.appendChild(copyBtn);
  }

  // 5. Floating Back-to-Top Button
  const topBtn = document.createElement("button");
  topBtn.type = "button";
  topBtn.className = "back-to-top";
  topBtn.setAttribute("aria-label", "Back to top");
  topBtn.textContent = "↑";
  document.body.appendChild(topBtn);

  window.addEventListener(
    "scroll",
    () => {
      topBtn.classList.toggle("show", window.scrollY > 320);
    },
    { passive: true }
  );

  topBtn.addEventListener("click", () => {
    window.scrollTo({ top: 0, behavior: "smooth" });
  });
});
