<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>TechSpark 2027 | College Tech Fest</title>

<style>
/* EDIT ZONE 1: COLOURS AND FONTS */
:root {
  --main-color: #4C1D95;
  --background-color: #F5F3FF;
  --accent-color: #BE185D;
  --text-color: #1F2937;
  --heading-font: "Trebuchet MS", sans-serif;
  --body-font: Verdana, sans-serif;
  --corner: 12px;

  /* EDIT ZONE 2: ANIMATION */
  --fade-time: 0.8s;
  --fade-distance: 40px;
  --hover-time: 0.3s;
  --hover-lift: -8px;
}

/* GENERAL STYLES */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  scroll-behavior: smooth;
}

body {
  font-family: var(--body-font);
  background: var(--background-color);
  color: var(--text-color);
  line-height: 1.6;
}

h1, h2, h3 {
  font-family: var(--heading-font);
}

section {
  padding: 75px 8%;
  scroll-margin-top: 75px;
}

.section-title {
  color: var(--main-color);
  text-align: center;
  font-size: 2.3rem;
  margin-bottom: 15px;
}

.section-subtitle {
  text-align: center;
  margin-bottom: 40px;
}

.btn {
  display: inline-block;
  background: var(--accent-color);
  color: white;
  padding: 13px 25px;
  border-radius: var(--corner);
  text-decoration: none;
  font-weight: bold;
  border: none;
  cursor: pointer;
  transition: transform var(--hover-time),
              background var(--hover-time);
}

.btn:hover {
  background: var(--main-color);
  transform: translateY(-3px);
}

/* SCROLL ANIMATION */
.fade-in {
  opacity: 0;
  transform: translateY(var(--fade-distance));
  transition: opacity var(--fade-time),
              transform var(--fade-time);
}

.fade-in.visible {
  opacity: 1;
  transform: translateY(0);
}

/* HEADER SECTION */
header {
  background: var(--main-color);
  color: white;
  padding: 15px 8%;
  display: flex;
  justify-content: space-between;
  align-items: center;
  position: sticky;
  top: 0;
  z-index: 1000;
}

.logo {
  font-family: var(--heading-font);
  font-size: 1.5rem;
  font-weight: bold;
}

nav {
  display: flex;
  gap: 22px;
}

nav a {
  color: white;
  text-decoration: none;
  font-size: 0.9rem;
  transition: color var(--hover-time);
}

nav a:hover {
  color: #FBCFE8;
}

.menu-toggle {
  display: none;
  background: none;
  color: white;
  border: none;
  font-size: 1.8rem;
  cursor: pointer;
}

/* HERO SECTION */
#home {
  min-height: 580px;
  background: linear-gradient(135deg, var(--main-color), #7E22CE);
  color: white;
  text-align: center;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  padding: 90px 8%;
}

.hero-tag {
  background: rgba(255,255,255,0.15);
  padding: 8px 18px;
  border-radius: 30px;
  margin-bottom: 20px;
}

#home h1 {
  font-size: clamp(2.5rem, 6vw, 4.5rem);
  max-width: 850px;
  line-height: 1.15;
  margin-bottom: 20px;
}

#home p {
  font-size: 1.1rem;
  margin-bottom: 25px;
}

.event-info {
  margin: 10px 0 25px;
  font-size: 1rem;
}

#home .btn {
  background: var(--accent-color);
}

.countdown-title {
  margin-top: 35px;
  margin-bottom: 12px;
}

.countdown {
  display: flex;
  justify-content: center;
  gap: 15px;
  flex-wrap: wrap;
}

.count-box {
  background: rgba(255,255,255,0.15);
  border: 1px solid rgba(255,255,255,0.3);
  padding: 12px 18px;
  border-radius: var(--corner);
  min-width: 85px;
}

.count-box span {
  display: block;
  font-size: 1.8rem;
  font-weight: bold;
}

.count-box small {
  font-size: 0.75rem;
}

/* ABOUT SECTION */
#about {
  text-align: center;
}

.about-content {
  max-width: 800px;
  margin: auto;
  font-size: 1.05rem;
}

/* EVENTS SECTION */
#events {
  background: #EDE9FE;
}

.event-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 25px;
  max-width: 1100px;
  margin: auto;
}

.event-card {
  background: white;
  padding: 30px 20px;
  text-align: center;
  border-radius: var(--corner);
  box-shadow: 0 5px 15px rgba(0,0,0,0.06);
  transition: transform var(--hover-time),
              box-shadow var(--hover-time);
}

.event-card:hover {
  transform: translateY(var(--hover-lift));
  box-shadow: 0 12px 25px rgba(76,29,149,0.15);
}

.event-icon {
  font-size: 2.8rem;
  margin-bottom: 15px;
}

.event-card h3 {
  color: var(--main-color);
  margin-bottom: 10px;
}

/* SCHEDULE SECTION */
.timeline {
  max-width: 700px;
  margin: auto;
  border-left: 3px solid var(--main-color);
  padding-left: 30px;
}

.timeline-item {
  position: relative;
  padding: 0 0 30px 15px;
}

.timeline-item::before {
  content: "";
  position: absolute;
  left: -40px;
  top: 7px;
  width: 16px;
  height: 16px;
  background: var(--accent-color);
  border-radius: 50%;
}

.timeline-item h3 {
  color: var(--main-color);
  font-size: 1.2rem;
}

.timeline-item p {
  margin-top: 5px;
}

/* FAQ SECTION */
#faq {
  background: #EDE9FE;
}

.faq-container {
  max-width: 800px;
  margin: auto;
}

.faq-item {
  background: white;
  margin-bottom: 15px;
  border-radius: var(--corner);
  overflow: hidden;
}

.faq-question {
  width: 100%;
  padding: 18px 20px;
  border: none;
  background: white;
  color: var(--main-color);
  font-family: var(--heading-font);
  font-size: 1.05rem;
  font-weight: bold;
  text-align: left;
  cursor: pointer;
  display: flex;
  justify-content: space-between;
  gap: 12px;
}

.faq-answer {
  display: none;
  padding: 0 20px 20px;
}

.faq-item.active .faq-answer {
  display: block;
}

/* CONTACT SECTION */
#contact {
  text-align: center;
}

.contact-card {
  max-width: 600px;
  margin: auto;
  background: white;
  padding: 35px;
  border-radius: var(--corner);
  box-shadow: 0 5px 20px rgba(0,0,0,0.06);
}

.contact-card p {
  margin: 12px 0;
}

/* FOOTER SECTION */
footer {
  background: var(--main-color);
  color: white;
  text-align: center;
  padding: 25px 15px;
}

footer p {
  font-size: 0.9rem;
}

/* MOBILE RESPONSIVE DESIGN */
@media (max-width: 768px) {
  header {
    flex-wrap: wrap;
  }

  .menu-toggle {
    display: block;
  }

  nav {
    display: none;
    flex-direction: column;
    width: 100%;
    padding: 15px 0;
    gap: 15px;
  }

  nav.active {
    display: flex;
  }

  nav a {
    padding: 5px;
  }

  section {
    padding: 60px 6%;
  }

  .event-grid {
    grid-template-columns: repeat(2, 1fr);
  }

  #home {
    min-height: 600px;
  }
}

@media (max-width: 480px) {
  .event-grid {
    grid-template-columns: 1fr;
  }

  #home h1 {
    font-size: 2.5rem;
  }

  .countdown {
    gap: 8px;
  }

  .count-box {
    min-width: 70px;
    padding: 10px;
  }

  .count-box span {
    font-size: 1.4rem;
  }

  .section-title {
    font-size: 1.9rem;
  }

  .contact-card {
    padding: 25px 15px;
  }
}
</style>
</head>

<body>

<!-- HEADER SECTION -->
<header>
  <div class="logo">⚡ TechSpark 2027</div>

  <button class="menu-toggle"
          id="menuToggle"
          aria-label="Toggle navigation"
          aria-expanded="false">
    ☰
  </button>

  <nav id="navigation">
    <a href="#home">Home</a>
    <a href="#about">About</a>
    <a href="#events">Events</a>
    <a href="#schedule">Schedule</a>
    <a href="#faq">FAQs</a>
    <a href="#contact">Contact</a>
  </nav>
</header>

<!-- HERO SECTION -->
<section id="home">
  <div class="hero-tag">🚀 The Ultimate College Tech Fest</div>

  <h1>One day. Five events. Endless ideas.</h1>

  <p>
    Think. Create. Compete. Celebrate.<br>
    Get ready to experience technology like never before!
  </p>

  <div class="event-info">
    📅 20 February 2027 &nbsp; | &nbsp; 🕘 9 AM<br>
    📍 College Main Auditorium
  </div>

  <a href="#events" class="btn">View Events ↓</a>

  <h3 class="countdown-title">⏳ Countdown to TechSpark 2027</h3>

  <div class="countdown" id="countdown">
    <div class="count-box">
      <span id="days">00</span>
      <small>Days</small>
    </div>

    <div class="count-box">
      <span id="hours">00</span>
      <small>Hours</small>
    </div>

    <div class="count-box">
      <span id="minutes">00</span>
      <small>Minutes</small>
    </div>

    <div class="count-box">
      <span id="seconds">00</span>
      <small>Seconds</small>
    </div>
  </div>
</section>

<!-- ABOUT SECTION -->
<section id="about" class="fade-in">
  <h2 class="section-title">About TechSpark 2027</h2>

  <p class="section-subtitle">
    Where creativity meets technology!
  </p>

  <div class="about-content">
    <p>
      Welcome to <strong>TechSpark 2027</strong>, an exciting
      one-day college tech fest designed for curious minds,
      creative thinkers and technology enthusiasts.
    </p>

    <br>

    <p>
      Explore new ideas, test your skills, challenge yourself
      and enjoy an amazing day filled with coding, quizzes,
      creativity, innovation and gaming.
    </p>

    <br>

    <p>
      Whether you're a beginner or a tech enthusiast,
      there's something exciting waiting for you!
    </p>
  </div>
</section>

<!-- EVENTS SECTION -->
<section id="events" class="fade-in">
  <h2 class="section-title">Our Events</h2>

  <p class="section-subtitle">
    Five exciting events. Endless opportunities!
  </p>

  <div class="event-grid">

    <div class="event-card">
      <div class="event-icon">💻</div>
      <h3>Coding Contest</h3>
      <p>Challenge your programming skills and solve problems.</p>
    </div>

    <div class="event-card">
      <div class="event-icon">🧠</div>
      <h3>Quiz</h3>
      <p>Test your knowledge and show off your quick thinking.</p>
    </div>

    <div class="event-card">
      <div class="event-icon">🎨</div>
      <h3>Poster Design</h3>
      <p>Turn your imagination into creative visual designs.</p>
    </div>

    <div class="event-card">
      <div class="event-icon">🔬</div>
      <h3>Project Expo</h3>
      <p>Showcase innovative ideas and exciting projects.</p>
    </div>

    <div class="event-card">
      <div class="event-icon">🎮</div>
      <h3>Gaming</h3>
      <p>Bring your gaming spirit and enjoy the competition.</p>
    </div>

  </div>
</section>

<!-- SCHEDULE SECTION -->
<section id="schedule" class="fade-in">
  <h2 class="section-title">Event Schedule</h2>

  <p class="section-subtitle">
    A day packed with excitement!
  </p>

  <div class="timeline">

    <div class="timeline-item">
      <h3>🕘 9:00 AM</h3>
      <p>Inauguration</p>
    </div>

    <div class="timeline-item">
      <h3>🕙 10:00 AM</h3>
      <p>Events Begin</p>
    </div>

    <div class="timeline-item">
      <h3>🍽️ 1:00 PM</h3>
      <p>Lunch</p>
    </div>

    <div class="timeline-item">
      <h3>🏆 2:00 PM</h3>
      <p>Finals</p>
    </div>

    <div class="timeline-item">
      <h3>🎉 4:00 PM</h3>
      <p>Prize Distribution</p>
    </div>

  </div>
</section>

<!-- FAQ SECTION -->
<section id="faq" class="fade-in">
  <h2 class="section-title">Frequently Asked Questions</h2>

  <p class="section-subtitle">
    Got questions? We've got answers!
  </p>

  <div class="faq-container">

    <div class="faq-item">
      <button class="faq-question" aria-expanded="false">
        When is TechSpark 2027?
        <span>＋</span>
      </button>

      <div class="faq-answer">
        <p>
          TechSpark 2027 takes place on 20 February 2027,
          starting at 9 AM.
        </p>
      </div>
    </div>

    <div class="faq-item">
      <button class="faq-question" aria-expanded="false">
        Where will the event happen?
        <span>＋</span>
      </button>

      <div class="faq-answer">
        <p>
          The event will take place at the College Main Auditorium.
        </p>
      </div>
    </div>

    <div class="faq-item">
      <button class="faq-question" aria-expanded="false">
        What events can I participate in?
        <span>＋</span>
      </button>

      <div class="faq-answer">
        <p>
          You can explore Coding Contest, Quiz, Poster Design,
          Project Expo and Gaming. Add details here for
          registration and participation rules.
        </p>
      </div>
    </div>

  </div>
</section>

<!-- CONTACT SECTION -->
<section id="contact" class="fade-in">
  <h2 class="section-title">Get In Touch</h2>

  <p class="section-subtitle">
    Have questions? We'd love to hear from you!
  </p>

  <div class="contact-card">
    <h3>📩 Contact Information</h3>

    <p>📍 Venue: College Main Auditorium</p>

    <p>📅 Date: 20 February 2027</p>

    <p>🕘 Time: 9 AM</p>

    <p>📧 Email: Add details here</p>

    <p>📞 Contact Number: Add details here</p>
  </div>
</section>

<!-- FOOTER SECTION -->
<footer>
  <h3>⚡ TechSpark 2027</h3>

  <p>One day. Five events. Endless ideas.</p>

  <p>Made with ❤️ for technology enthusiasts.</p>

  <p>© 2027 TechSpark. All rights reserved.</p>
</footer>

<script>
// EDIT ZONE 3: SETTINGS
const FADE_START = 0.2;
const EVENT_DATE = "2027-02-20T09:00:00";

// COUNTDOWN FEATURE
const eventTime = new Date(EVENT_DATE).getTime();

function updateCountdown() {
  const now = new Date().getTime();
  const difference = eventTime - now;

  if (difference <= 0) {
    document.getElementById("countdown").innerHTML =
      "<h2>The event has started!</h2>";
    clearInterval(countdownTimer);
    return;
  }

  const days = Math.floor(
    difference / (1000 * 60 * 60 * 24)
  );

  const hours = Math.floor(
    (difference / (1000 * 60 * 60)) % 24
  );

  const minutes = Math.floor(
    (difference / (1000 * 60)) % 60
  );

  const seconds = Math.floor(
    (difference / 1000) % 60
  );

  document.getElementById("days").textContent =
    String(days).padStart(2, "0");

  document.getElementById("hours").textContent =
    String(hours).padStart(2, "0");

  document.getElementById("minutes").textContent =
    String(minutes).padStart(2, "0");

  document.getElementById("seconds").textContent =
    String(seconds).padStart(2, "0");
}

updateCountdown();

const countdownTimer = setInterval(updateCountdown, 1000);

// MOBILE MENU
const menuToggle = document.getElementById("menuToggle");
const navigation = document.getElementById("navigation");

menuToggle.addEventListener("click", function() {
  navigation.classList.toggle("active");

  const isOpen = navigation.classList.contains("active");

  menuToggle.setAttribute("aria-expanded", isOpen);
  menuToggle.textContent = isOpen ? "✕" : "☰";
});

// SMOOTH MENU SCROLL
document.querySelectorAll('nav a, .btn').forEach(link => {
  link.addEventListener("click", function() {
    navigation.classList.remove("active");
    menuToggle.setAttribute("aria-expanded", "false");
    menuToggle.textContent = "☰";
  });
});

// SCROLL FADE ANIMATION
const observer = new IntersectionObserver(
  (entries, observer) => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        entry.target.classList.add("visible");
        observer.unobserve(entry.target);
      }
    });
  },
  {
    threshold: FADE_START
  }
);

document.querySelectorAll(".fade-in").forEach(section => {
  observer.observe(section);
});

// FAQ ACCORDION
document.querySelectorAll(".faq-question").forEach(button => {
  button.addEventListener("click", function() {
    const item = this.parentElement;
    const isOpen = item.classList.contains("active");

    // Close all FAQ answers
    document.querySelectorAll(".faq-item").forEach(faq => {
      faq.classList.remove("active");
      faq.querySelector(".faq-question").setAttribute(
        "aria-expanded", "false"
      );
      faq.querySelector(".faq-question span").textContent = "＋";
    });

    // Open selected answer
    if (!isOpen) {
      item.classList.add("active");
      this.setAttribute("aria-expanded", "true");
      this.querySelector("span").textContent = "−";
    }
  });
});
</script>

</body>
</html>