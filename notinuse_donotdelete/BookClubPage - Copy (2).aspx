<%@ Page Language="C#" AutoEventWireup="true" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <title>Bookmarked Bunch – Where Stories Spark New Adventures</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <style>
        body { font-family: 'Poppins', Arial, sans-serif; background: #f4f1f8; color: #3d2c56; line-height: 1.6; }
        nav { background: #6d4ced; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; color: white; font-weight: 600; box-shadow: 0 4px 8px rgba(109, 76, 237, 0.3); }
        nav .logo { font-size: 1.8em; }
        nav ul { list-style: none; display: flex; gap: 25px; }
        nav ul li a { color: white; text-decoration: none; padding: 8px 12px; border-radius: 6px; transition: background 0.3s; }
        nav ul li a:hover { background: rgba(255,255,255,0.12); }
        header { background: url('images/idea_book.jpg') center center/cover no-repeat; height: 340px; display: flex; flex-direction: column; justify-content: center; align-items: center; text-align: center; color: white; text-shadow: 2px 3px 8px rgba(0,0,0,0.7); }
        header h1 { font-size: 3.1rem; margin-bottom: 10px; font-weight: 700; letter-spacing: 1.2px; }
        header h2 { font-weight: 300; font-size: 1.5rem; font-style: italic; letter-spacing: 1.1px; }
        .container { max-width: 1100px; margin: 40px auto; padding: 0 20px; }
        .grid { display: grid; grid-template-columns: repeat(auto-fit,minmax(320px,1fr)); gap: 28px; }
        .card { background: white; border-radius: 16px; box-shadow: 0 12px 18px rgba(101,86,156,0.15); overflow: hidden; display: flex; flex-direction: column; transition: transform 0.3s, box-shadow 0.3s; opacity: 0; transform: translateY(20px); }
        .card.visible { opacity: 1; transform: translateY(0); }
        .card:hover { transform: translateY(-8px); box-shadow: 0 22px 35px rgba(101,86,156,0.3);}
        .card img { width: 100%; object-fit: cover; max-height: 180px; }
        .card-content { padding: 20px 25px; flex: 1; display: flex; flex-direction: column; }
        h2.section-title { color: #6d4ced; font-weight: 700; font-size: 1.8rem; margin-bottom: 18px; }
        ul { list-style: disc inside none; padding-left: 0; flex-grow: 1; font-size: 1.05rem; }
        ul li { margin-bottom: 12px; }
        .contact p { font-size: 1.2rem; margin-top: auto; }
        footer { background: #6d4ced; color: white; text-align: center; padding: 18px 20px; font-size: 0.95rem; font-weight: 600; margin-top: 50px; border-radius: 0 0 16px 16px; box-shadow: 0 -4px 8px rgba(109,76,237,0.25);}
        @media (max-width: 480px) { header h1 { font-size: 2.4rem;} header h2 { font-size: 1.2rem;} nav ul { gap: 12px;} }
    </style>
    <script>
        document.addEventListener("DOMContentLoaded", () => {
            const navLinks = document.querySelectorAll('nav ul li a[href^="#"]');
            navLinks.forEach(link => {
                link.addEventListener('click', e => {
                    e.preventDefault();
                    const targetID = link.getAttribute('href').substr(1);
                    const targetSection = document.getElementById(targetID);
                    if(targetSection) targetSection.scrollIntoView({ behavior: 'smooth' });
                });
            });
            const cards = document.querySelectorAll('.card');
            const observer = new IntersectionObserver(entries => {
                entries.forEach(entry => {
                    if(entry.isIntersecting) {
                        entry.target.classList.add('visible');
                        observer.unobserve(entry.target);
                    }
                });
            }, { threshold: 0.15 });
            cards.forEach(card => observer.observe(card));
        });
    </script>
</head>
<body>
<form id="form1" runat="server">

    <!-- Navigation -->
    <nav>
        <div class="logo"></div>
        <ul>
            <li><a href="#whatwedo">MPE Book Club</a></li>
            <li><a href="#whyjoin">Why Become a Member?</a></li>
            <li><a href="#events">Upcoming Adventures</a></li>
            <li><a href="#contact">Get in Touch</a></li>
        </ul>
    </nav>

    <!-- Hero Section -->
    <header>
        <h1>Where Stories Spark New Adventures</h1>
        <h2>Your Next Favorite Book Club Awaits!</h2>
    </header>

    <!-- Main Content -->
    <div class="container">
        <div class="grid">

            <!-- What We Do Card -->
            <section class="card" id="whatwedo" tabindex="0">
                <img src="images/art_book.jpg" alt="Reading book" />
                <div class="card-content">
                    <h2 class="section-title">Our Passion</h2>
                    <ul>
                        <li>Jump into vibrant online forums and lively meetups.</li>
                        <li>Discover monthly handpicked Book Picks just for you.</li>
                        <li>Engage in inspiring discussions with fellow book lovers.</li>
                        <li>Challenge yourself with fun reading goals and events.</li>
                        <li>Build lasting connections with a community that shares your love for books.</li>
                        <li>Explore fresh genres and uncover hidden gems.</li>
                        <li>Share your unique voice in a welcoming and supportive environment.</li>
                    </ul>
                </div>
            </section>

            <!-- Why Join Card -->
            <section class="card" id="whyjoin" tabindex="0">
                <img src="images/book_stack.jpg" alt="Stack of books" />
                <div class="card-content">
                    <h2 class="section-title">Why Become a Member?</h2>
                    <ul>
                        <li>Get exclusive invites to author talks, themed gatherings, and special events.</li>
                        <li>Enjoy access to members-only activities and giveaways.</li>
                        <li>No experience needed just bring your passion for reading!</li>
                    </ul>
                </div>
            </section>

            <!-- Upcoming Events Card -->
            <section class="card" id="events" tabindex="0">
                <img src="images/cd_store.jpg" alt="Upcoming event" />
                <div class="card-content">
                    <h2 class="section-title">Upcoming Adventures</h2>
                    <p><strong>Launch Date:</strong> 12th Aug 2025</p>
                    <p>Join MPE Book Club and be part of a community where every reader belongs!</p>
                </div>
            </section>

            <!-- Contact Card -->
            <section class="card contact" id="contact" tabindex="0">
                <div class="card-content">
                    <h2 class="section-title">Get in Touch</h2>
                    <p><a href="mailto:khushboo.kumari@intel.com">khushboo.kumari@intel.com</a></p>
                </div>
            </section>

        </div>
    </div>

    <!-- Footer -->
    <footer>
        &copy; 2025 Bookmarked Bunch | Created with passion for book lovers
    </footer>

</form>
</body>
</html>
