<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
  <meta name="description" content="High on Summit offers premium trekking experiences in Nepal. Luxury Everest Base Camp, Annapurna Circuit, and more. Book your Himalayan adventure today.">
  <meta name="keywords" content="Nepal trekking, Everest trek, Annapurna trek, luxury trekking, High on Summit, Himalayan adventure">
  <meta name="author" content="High on Summit">
  <meta property="og:title" content="High on Summit | Premium Trekking in Nepal">
  <meta property="og:description" content="Luxury Himalayan treks with expert guides. Unforgettable journeys to Everest, Annapurna, and beyond.">
  <title>High on Summit | Premium Trekking Nepal</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,300;14..32,400;14..32,500;14..32,600;14..32,700;14..32,800&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Inter', sans-serif;
      background-color: #ffffff;
      color: #1a2c3e;
      scroll-behavior: smooth;
      overflow-x: hidden;
    }

    /* Premium color scheme: clean white, deep navy blues, subtle gradients */
    :root {
      --primary-dark: #0b2b3b;
      --primary-blue: #1e5f7a;
      --accent-gold: #c9a03d;
      --light-bg: #f8fafc;
      --glass-bg: rgba(255, 255, 255, 0.9);
      --shadow-lg: 0 20px 35px -12px rgba(0,0,0,0.1);
    }

    /* Scroll animations */
    .fade-up {
      opacity: 0;
      transform: translateY(30px);
      transition: opacity 0.9s cubic-bezier(0.2, 0.9, 0.4, 1), transform 0.9s ease;
    }
    .fade-up.visible {
      opacity: 1;
      transform: translateY(0);
    }

    /* Sticky Navbar Glassmorphism */
    .navbar {
      position: sticky;
      top: 0;
      z-index: 1000;
      background: rgba(255, 255, 255, 0.85);
      backdrop-filter: blur(14px);
      box-shadow: 0 4px 20px rgba(0,0,0,0.03);
      padding: 0.9rem 5%;
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
      transition: all 0.3s;
    }
    .logo {
      font-size: 1.8rem;
      font-weight: 800;
      background: linear-gradient(135deg, #0b2b3b, #1e5f7a);
      -webkit-background-clip: text;
      background-clip: text;
      color: transparent;
      letter-spacing: -0.5px;
    }
    .nav-links {
      display: flex;
      gap: 2rem;
      align-items: center;
      flex-wrap: wrap;
    }
    .nav-links a {
      text-decoration: none;
      font-weight: 500;
      color: #1e2f3a;
      transition: 0.2s;
      font-size: 1rem;
    }
    .nav-links a:hover {
      color: #1e5f7a;
    }
    .btn-cta-nav {
      background: #1e5f7a;
      padding: 0.5rem 1.3rem;
      border-radius: 40px;
      color: white !important;
      font-weight: 600;
      transition: 0.2s;
    }
    .btn-cta-nav:hover {
      background: #0b2b3b;
      transform: scale(1.02);
    }

    /* Hero Section Fullscreen */
    .hero {
      position: relative;
      height: 100vh;
      min-height: 700px;
      background: linear-gradient(rgba(0,0,0,0.35), rgba(0,0,0,0.45)), url('https://images.pexels.com/photos/5728971/pexels-photo-5728971.jpeg?auto=compress&cs=tinysrgb&w=1600') center/cover no-repeat;
      background-attachment: fixed;
      display: flex;
      align-items: center;
      justify-content: center;
      text-align: center;
      color: white;
    }
    .hero-content {
      max-width: 850px;
      padding: 2rem;
      backdrop-filter: brightness(0.9);
    }
    .hero h1 {
      font-size: 3.8rem;
      font-weight: 800;
      letter-spacing: -1px;
      margin-bottom: 1rem;
      text-shadow: 0 2px 15px rgba(0,0,0,0.3);
    }
    .hero p {
      font-size: 1.3rem;
      margin-bottom: 2rem;
      font-weight: 400;
    }
    .btn-group {
      display: flex;
      gap: 1.5rem;
      justify-content: center;
      flex-wrap: wrap;
    }
    .btn-primary, .btn-outline {
      padding: 0.9rem 2rem;
      border-radius: 50px;
      font-weight: 600;
      transition: 0.25s;
      text-decoration: none;
      display: inline-block;
    }
    .btn-primary {
      background: #ffffff;
      color: #1e5f7a;
      box-shadow: 0 5px 15px rgba(0,0,0,0.1);
    }
    .btn-primary:hover {
      background: #f0f4f9;
      transform: translateY(-3px);
    }
    .btn-outline {
      border: 2px solid white;
      color: white;
      background: transparent;
    }
    .btn-outline:hover {
      background: white;
      color: #1e5f7a;
      transform: translateY(-3px);
    }

    /* General sections */
    .section {
      padding: 100px 5%;
      max-width: 1400px;
      margin: 0 auto;
    }
    .section-title {
      font-size: 2.5rem;
      font-weight: 700;
      text-align: center;
      margin-bottom: 2rem;
      color: #0b2b3b;
      letter-spacing: -0.5px;
    }
    .section-sub {
      text-align: center;
      color: #5a6e7a;
      margin-bottom: 3rem;
    }

    /* Trek Cards Grid */
    .cards-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(310px, 1fr));
      gap: 2rem;
      margin-top: 2rem;
    }
    .trek-card {
      background: white;
      border-radius: 24px;
      overflow: hidden;
      box-shadow: 0 15px 30px -10px rgba(0,0,0,0.08);
      transition: all 0.3s ease;
    }
    .trek-card:hover {
      transform: translateY(-12px);
      box-shadow: 0 30px 40px -15px rgba(0,0,0,0.15);
    }
    .trek-img {
      height: 220px;
      background-size: cover;
      background-position: center;
    }
    .trek-info {
      padding: 1.5rem;
    }
    .trek-info h3 {
      font-size: 1.5rem;
      margin-bottom: 0.3rem;
    }
    .trek-duration {
      color: #1e5f7a;
      font-weight: 500;
      margin: 0.5rem 0;
    }
    .trek-price {
      font-size: 1.6rem;
      font-weight: 800;
      color: #c9a03d;
      margin: 0.8rem 0;
    }
    .btn-book-card {
      background: #1e5f7a;
      border: none;
      padding: 0.7rem 1rem;
      border-radius: 40px;
      color: white;
      font-weight: 600;
      cursor: pointer;
      width: 100%;
      transition: 0.2s;
    }
    .btn-book-card:hover {
      background: #0b2b3b;
    }

    /* Regions grid - large visual */
    .regions-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
      gap: 1.8rem;
    }
    .region-card {
      position: relative;
      height: 380px;
      border-radius: 28px;
      overflow: hidden;
      background-size: cover;
      background-position: center;
      cursor: pointer;
      transition: transform 0.4s ease;
    }
    .region-card:hover {
      transform: scale(1.02);
    }
    .region-card .overlay {
      position: absolute;
      inset: 0;
      background: linear-gradient(to top, rgba(0,0,0,0.7), transparent);
      display: flex;
      align-items: flex-end;
      justify-content: center;
      padding: 2rem;
      font-size: 2rem;
      font-weight: 800;
      color: white;
      text-shadow: 0 2px 5px black;
      transition: 0.3s;
    }
    .region-card:hover .overlay {
      background: linear-gradient(to top, rgba(0,0,0,0.85), rgba(30,95,122,0.4));
      font-size: 2.2rem;
    }

    /* About split layout */
    .about-split {
      display: flex;
      flex-wrap: wrap;
      gap: 3rem;
      margin-top: 2rem;
    }
    .about-text {
      flex: 1.2;
    }
    .cofounders {
      flex: 1;
      display: flex;
      flex-direction: column;
      gap: 2rem;
    }
    .profile-card {
      background: #ffffff;
      border-radius: 32px;
      padding: 1.8rem;
      text-align: center;
      box-shadow: var(--shadow-lg);
      transition: all 0.3s;
    }
    .profile-card:hover {
      transform: translateY(-8px);
    }
    .profile-img {
      width: 130px;
      height: 130px;
      border-radius: 50%;
      object-fit: cover;
      margin: 0 auto 1rem;
      background: #d9e2e8;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 3rem;
      color: #1e5f7a;
      background: #eef2f5;
    }
    .profile-card h3 {
      font-size: 1.6rem;
      margin: 0.5rem 0;
    }
    /* Gallery Masonry style */
    .gallery-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
      gap: 1.5rem;
    }
    .gallery-item {
      position: relative;
      border-radius: 20px;
      overflow: hidden;
      height: 260px;
      background-size: cover;
      background-position: center;
      transition: 0.3s;
    }
    .gallery-item:hover {
      transform: scale(1.02);
      box-shadow: 0 20px 25px -12px rgba(0,0,0,0.2);
    }
    .gallery-item .overlay-gallery {
      position: absolute;
      inset: 0;
      background: rgba(0,0,0,0.2);
      transition: 0.3s;
    }
    .gallery-item:hover .overlay-gallery {
      background: rgba(0,0,0,0.5);
    }

    /* Smart booking form */
    .booking-form {
      background: white;
      border-radius: 40px;
      padding: 2.5rem;
      box-shadow: 0 25px 45px -12px rgba(0,0,0,0.12);
      max-width: 900px;
      margin: 2rem auto;
    }
    .form-row {
      display: flex;
      flex-wrap: wrap;
      gap: 1.5rem;
      margin-bottom: 1.5rem;
    }
    .form-group {
      flex: 1;
      min-width: 200px;
    }
    input, select, textarea {
      width: 100%;
      padding: 0.9rem 1rem;
      border-radius: 30px;
      border: 1px solid #e0e7ed;
      font-family: 'Inter', sans-serif;
      transition: 0.2s;
    }
    input:focus, select:focus, textarea:focus {
      outline: none;
      border-color: #1e5f7a;
      box-shadow: 0 0 0 3px rgba(30,95,122,0.2);
    }
    .btn-submit {
      background: #1e5f7a;
      color: white;
      border: none;
      padding: 1rem 2rem;
      border-radius: 50px;
      font-weight: 700;
      cursor: pointer;
      width: 100%;
      font-size: 1rem;
    }
    .contact-links {
      display: flex;
      justify-content: center;
      gap: 2rem;
      flex-wrap: wrap;
      margin: 2rem 0;
    }
    .contact-icon {
      font-size: 1.6rem;
      background: #f0f4f8;
      padding: 0.8rem 1.4rem;
      border-radius: 60px;
      text-decoration: none;
      color: #1e5f7a;
      font-weight: 500;
      transition: 0.2s;
      display: inline-flex;
      align-items: center;
      gap: 0.6rem;
    }
    .footer {
      background: #0b2b3b;
      color: #d4e2ec;
      padding: 3rem 5% 2rem;
      text-align: center;
    }
    .back-to-top {
      position: fixed;
      bottom: 30px;
      right: 30px;
      background: #1e5f7a;
      color: white;
      width: 48px;
      height: 48px;
      border-radius: 60px;
      display: flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      opacity: 0;
      transition: 0.3s;
      z-index: 99;
      box-shadow: 0 4px 12px rgba(0,0,0,0.2);
    }
    .loader-wrapper {
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      background: white;
      display: flex;
      align-items: center;
      justify-content: center;
      z-index: 9999;
      transition: opacity 0.6s;
    }
    .loader {
      width: 48px;
      height: 48px;
      border: 5px solid #e2e8f0;
      border-top: 5px solid #1e5f7a;
      border-radius: 50%;
      animation: spin 1s linear infinite;
    }
    @keyframes spin { 0% { transform: rotate(0deg); } 100% { transform: rotate(360deg); } }
    @media (max-width: 860px) {
      .navbar { flex-direction: column; gap: 1rem; }
      .nav-links { justify-content: center; gap: 1rem; }
      .hero h1 { font-size: 2.5rem; }
    }
  </style>
</head>
<body>
<div class="loader-wrapper" id="loader">
  <div class="loader"></div>
</div>

<nav class="navbar" id="navbar">
  <div class="logo">High on Summit</div>
  <div class="nav-links">
    <a href="#home">Home</a>
    <a href="#treks">Treks</a>
    <a href="#regions">Regions</a>
    <a href="#about">About</a>
    <a href="#gallery">Gallery</a>
    <a href="#contact">Contact</a>
    <a href="#booking" class="btn-cta-nav">Book Now</a>
  </div>
</nav>

<section id="home" class="hero">
  <div class="hero-content">
    <h1>Reach Your Peak with High on Summit</h1>
    <p>Premium Trekking Experiences in Nepal</p>
    <div class="btn-group">
      <a href="#treks" class="btn-primary">Explore Treks</a>
      <a href="#booking" class="btn-outline">Book Now</a>
    </div>
  </div>
</section>

<main>
  <!-- TREK PACKAGES -->
  <section id="treks" class="section">
    <h2 class="section-title fade-up">Signature Treks</h2>
    <div class="cards-grid" id="trek-container"></div>
  </section>

  <!-- REGIONS VISUAL GRID -->
  <section id="regions" class="section">
    <h2 class="section-title fade-up">Trekking Regions</h2>
    <div class="regions-grid" id="regions-grid"></div>
  </section>

  <!-- ABOUT split -->
  <section id="about" class="section">
    <h2 class="section-title fade-up">About High on Summit</h2>
    <div class="about-split">
      <div class="about-text fade-up">
        <p style="font-size: 1.1rem; line-height: 1.5; margin-bottom: 1rem;">High on Summit is Nepal's premier luxury trekking company, blending Himalayan expertise with world-class hospitality. Founded by veteran mountaineers, we curate journeys that prioritize safety, authentic cultural immersion, and unparalleled comfort. Every itinerary is designed for discerning travelers seeking transformative mountain experiences without compromise.</p>
        <p style="font-size: 1rem; color: #2c4b5e;">With a 100% safety record and certified guides, we offer exclusive permits, boutique teahouse upgrades, and private helicopter options. Your adventure, elevated.</p>
      </div>
      <div class="cofounders">
        <div class="profile-card fade-up">
          <div class="profile-img"><i class="fas fa-mountain"></i></div>
          <h3>Radhi Broka</h3>
          <p style="color:#1e5f7a; font-weight:600;">Co-Founder & Head Guide</p>
          <p>14+ years guiding Everest & Annapurna. Radhi brings Sherpa heritage and premium service ethos, ensuring each trek exceeds luxury expectations.</p>
        </div>
        <div class="profile-card fade-up">
          <div class="profile-img"><i class="fas fa-hiking"></i></div>
          <h3>Gaurav Shapota</h3>
          <p style="color:#1e5f7a; font-weight:600;">Co-Founder & Operations</p>
          <p>Expedition logistics expert & sustainability advocate. Gaurav oversees premium lodge networks and safety protocols for an elite experience.</p>
        </div>
      </div>
    </div>
  </section>

  <!-- GALLERY Premium Grid -->
  <section id="gallery" class="section">
    <h2 class="section-title fade-up">Moments from the Himalayas</h2>
    <div class="gallery-grid" id="gallery-grid"></div>
  </section>

  <!-- SMART BOOKING SYSTEM -->
  <section id="booking" class="section">
    <h2 class="section-title fade-up">Plan Your Expedition</h2>
    <div class="booking-form fade-up">
      <form id="bookingForm">
        <div class="form-row">
          <div class="form-group"><input type="text" id="fullName" placeholder="Full Name" required></div>
          <div class="form-group">
            <select id="country" required><option value="">Select Country</option><option>Nepal</option><option>USA</option><option>UK</option><option>Australia</option><option>Germany</option><option>France</option><option>India</option><option>Other</option></select>
          </div>
        </div>
        <div class="form-row">
          <div class="form-group">
            <select id="trekSelect" required><option value="">Select Trek</option><option>Everest Base Camp</option><option>Annapurna Base Camp</option><option>Mardi Himal</option><option>Poon Hill</option><option>Langtang Valley</option></select>
          </div>
          <div class="form-group"><input type="number" id="days" placeholder="Number of Days" required></div>
        </div>
        <div class="form-row">
          <div class="form-group"><input type="number" id="groupSize" placeholder="Group Size" required></div>
          <div class="form-group"><textarea rows="2" id="message" placeholder="Special requests / Message"></textarea></div>
        </div>
        <button type="submit" class="btn-submit">Send Inquiry <i class="fab fa-whatsapp"></i> / <i class="far fa-envelope"></i></button>
        <p style="font-size: 0.8rem; margin-top: 1rem; text-align:center;">We'll respond via WhatsApp or email within 2 hours.</p>
      </form>
    </div>
  </section>

  <!-- CONTACT SECTION -->
  <section id="contact" class="section" style="padding-top: 0;">
    <div class="contact-links">
      <a href="https://wa.me/9779812345678?text=Hello%20High%20on%20Summit%20I'm%20interested%20in%20trekking" target="_blank" class="contact-icon"><i class="fab fa-whatsapp"></i> WhatsApp</a>
      <a href="https://www.instagram.com/highonsummit" target="_blank" class="contact-icon"><i class="fab fa-instagram"></i> Instagram</a>
      <a href="mailto:info@highonsummit.com" class="contact-icon"><i class="far fa-envelope"></i> Gmail</a>
      <a href="tel:+9779851234567" class="contact-icon"><i class="fas fa-phone-alt"></i> +977 985-1234567</a>
    </div>
  </section>
</main>

<footer class="footer">
  <div style="display: flex; justify-content: center; gap: 2rem; margin-bottom: 1.5rem; flex-wrap: wrap;">
    <a href="#home" style="color: #bdd3e0; text-decoration: none;">Home</a>
    <a href="#treks" style="color: #bdd3e0; text-decoration: none;">Treks</a>
    <a href="#about" style="color: #bdd3e0; text-decoration: none;">About</a>
    <a href="#gallery" style="color: #bdd3e0; text-decoration: none;">Gallery</a>
  </div>
  <div><i class="fab fa-facebook-f"></i> <i class="fab fa-twitter"></i> <i class="fab fa-youtube"></i></div>
  <p style="margin-top: 1.5rem;">© 2025 High on Summit — Luxury Himalayan Adventures. All rights reserved.</p>
</footer>
<div class="back-to-top" id="backToTop"><i class="fas fa-arrow-up"></i></div>

<script>
  // Trek Data
  const treks = [
    { name: "Everest Base Camp Trek", duration: "14 Days", desc: "Classic Everest route, luxury lodges", price: "$899", img: "https://images.pexels.com/photos/1028225/pexels-photo-1028225.jpeg?auto=compress&cs=tinysrgb&w=600", trekId: "Everest Base Camp" },
    { name: "Annapurna Base Camp Trek", duration: "10 Days", desc: "Panoramic mountain views, hot springs", price: "$699", img: "https://images.pexels.com/photos/2774556/pexels-photo-2774556.jpeg?auto=compress&cs=tinysrgb&w=600", trekId: "Annapurna Base Camp" },
    { name: "Mardi Himal Trek", duration: "6 Days", desc: "Off the beaten path, pristine nature", price: "$499", img: "https://images.pexels.com/photos/417430/pexels-photo-417430.jpeg?auto=compress&cs=tinysrgb&w=600", trekId: "Mardi Himal" },
    { name: "Poon Hill Trek", duration: "5 Days", desc: "Sunrise spectacle, rhododendron forest", price: "$399", img: "https://images.pexels.com/photos/771071/pexels-photo-771071.jpeg?auto=compress&cs=tinysrgb&w=600", trekId: "Poon Hill" },
    { name: "Langtang Valley Trek", duration: "9 Days", desc: "Alpine meadows & glaciers", price: "$599", img: "https://images.pexels.com/photos/325193/pexels-photo-325193.jpeg?auto=compress&cs=tinysrgb&w=600", trekId: "Langtang Valley" }
  ];
  const trekContainer = document.getElementById('trek-container');
  treks.forEach(t => {
    const card = document.createElement('div');
    card.className = 'trek-card fade-up';
    card.innerHTML = `
      <div class="trek-img" style="background-image: url('${t.img}');"></div>
      <div class="trek-info">
        <h3>${t.name}</h3>
        <div class="trek-duration"><i class="far fa-clock"></i> ${t.duration}</div>
        <p>${t.desc}</p>
        <div class="trek-price">${t.price}</div>
        <button class="btn-book-card" data-trekname="${t.trekId}">Book Now →</button>
      </div>
    `;
    trekContainer.appendChild(card);
  });

  // Regions
  const regions = [
    { name: "Everest", img: "https://images.pexels.com/photos/3596533/pexels-photo-3596533.jpeg?auto=compress&cs=tinysrgb&w=1200" },
    { name: "Annapurna", img: "https://images.pexels.com/photos/3769702/pexels-photo-3769702.jpeg?auto=compress&cs=tinysrgb&w=1200" },
    { name: "Langtang", img: "https://images.pexels.com/photos/2845001/pexels-photo-2845001.jpeg?auto=compress&cs=tinysrgb&w=1200" },
    { name: "Mustang", img: "https://images.pexels.com/photos/732988/pexels-photo-732988.jpeg?auto=compress&cs=tinysrgb&w=1200" }
  ];
  const regionGrid = document.getElementById('regions-grid');
  regions.forEach(r => {
    const div = document.createElement('div');
    div.className = 'region-card fade-up';
    div.style.backgroundImage = `linear-gradient(to top, rgba(0,0,0,0.4), rgba(0,0,0,0.2)), url('${r.img}')`;
    div.innerHTML = `<div class="overlay">${r.name}</div>`;
    regionGrid.appendChild(div);
  });

  // Gallery images (premium)
  const galleryImgs = [
    "https://images.pexels.com/photos/2506927/pexels-photo-2506927.jpeg?auto=compress&cs=tinysrgb&w=600",
    "https://images.pexels.com/photos/932638/pexels-photo-932638.jpeg?auto=compress&cs=tinysrgb&w=600",
    "https://images.pexels.com/photos/674750/pexels-photo-674750.jpeg?auto=compress&cs=tinysrgb&w=600",
    "https://images.pexels.com/photos/4101555/pexels-photo-4101555.jpeg?auto=compress&cs=tinysrgb&w=600",
    "https://images.pexels.com/photos/416190/pexels-photo-416190.jpeg?auto=compress&cs=tinysrgb&w=600"
  ];
  const galleryDiv = document.getElementById('gallery-grid');
  galleryImgs.forEach(url => {
    const item = document.createElement('div');
    item.className = 'gallery-item fade-up';
    item.style.backgroundImage = `url('${url}')`;
    item.innerHTML = '<div class="overlay-gallery"></div>';
    galleryDiv.appendChild(item);
  });

  // Booking system: WhatsApp + mailto
  const form = document.getElementById('bookingForm');
  form.addEventListener('submit', (e) => {
    e.preventDefault();
    const name = document.getElementById('fullName').value.trim();
    const country = document.getElementById('country').value;
    const trek = document.getElementById('trekSelect').value;
    const days = document.getElementById('days').value;
    const groupSize = document.getElementById('groupSize').value;
    const message = document.getElementById('message').value;

    if(!name || !country || !trek || !days || !groupSize) {
      alert("Please fill all required fields.");
      return;
    }
    const baseMsg = `Hello High on Summit,%0AI am ${name} from ${country}.%0AI want to book ${trek} for ${days} days.%0AGroup size: ${groupSize}.%0AMessage: ${message}`;
    const waLink = `https://wa.me/9779812345678?text=${baseMsg}`;
    const mailLink = `mailto:info@highonsummit.com?subject=Trek Inquiry - ${trek}&body=Hello High on Summit,%0AI am ${name} from ${country}.%0AI want to book ${trek} for ${days} days.%0AGroup size: ${groupSize}.%0AMessage: ${message}`;
    
    const userChoice = confirm("Choose booking method:\nOK → WhatsApp\nCancel → Email");
    if(userChoice) {
      window.open(waLink, '_blank');
    } else {
      window.location.href = mailLink;
    }
  });

  // Dynamic Booking Buttons (cards)
  document.querySelectorAll('.btn-book-card').forEach(btn => {
    btn.addEventListener('click', (e) => {
      const trekName = btn.getAttribute('data-trekname');
      document.getElementById('trekSelect').value = trekName;
      document.getElementById('booking').scrollIntoView({ behavior: 'smooth' });
    });
  });

  // scroll animations observer
  const faders = document.querySelectorAll('.fade-up');
  const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
      if(entry.isIntersecting) {
        entry.target.classList.add('visible');
        observer.unobserve(entry.target);
      }
    });
  }, { threshold: 0.1 });
  faders.forEach(el => observer.observe(el));

  // Back to top button
  const backBtn = document.getElementById('backToTop');
  window.addEventListener('scroll', () => {
    if(window.scrollY > 400) backBtn.style.opacity = '1';
    else backBtn.style.opacity = '0';
  });
  backBtn.addEventListener('click', () => window.scrollTo({ top: 0, behavior: 'smooth' }));

  // loader remove
  window.addEventListener('load', () => {
    const loader = document.getElementById('loader');
    loader.style.opacity = '0';
    setTimeout(() => loader.style.display = 'none', 500);
    // set visible for already visible items
    faders.forEach(el => { if(el.getBoundingClientRect().top < window.innerHeight-100) el.classList.add('visible'); });
  });
  // Smooth all anchor links
  document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function(e) {
      const targetId = this.getAttribute('href');
      if(targetId === "#" || targetId === "") return;
      const target = document.querySelector(targetId);
      if(target) {
        e.preventDefault();
        target.scrollIntoView({ behavior: 'smooth' });
      }
    });
  });
</script>
</body>
</html>
