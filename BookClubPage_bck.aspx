<%@ Page Language="C#" AutoEventWireup="true" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
<meta charset="utf-8" />
<title>MPE Book Club : Future of Reading</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />

<style>
    body {
        font-family: 'Segoe UI','Poppins',sans-serif;
        margin: 0;
        background: radial-gradient(circle at top, #0f0c29, #302b63, #24243e);
        color: #fff;
        overflow-x: hidden;
    }
    nav {
        background: rgba(20,20,40,0.7);
        backdrop-filter: blur(8px);
        padding: 15px 40px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        position: sticky;top:0;z-index:100;
        border-bottom: 1px solid rgba(255,255,255,0.1);
    }
    .logo {
        font-size: 1.8em;font-weight:700;letter-spacing:1px;
        background: linear-gradient(90deg, #4facfe, #e738e7);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
    }
    nav ul { list-style:none;display:flex;gap:25px; }
    nav ul li a {
        padding: 8px 14px;
        border-radius: 8px;
        transition: all .3s ease;
        color: white;
    }
    nav ul li a:hover {
        background: rgba(255,255,255,0.12);
    }
    header {
        height: 400px;display:flex;flex-direction:column;
        justify-content:center;align-items:center;
        background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.6)),
                    url('images/idea_book.jpg') center/cover no-repeat;
        text-align:center;
    }
    header h1 {font-size:3rem;animation: glow 2s ease-in-out infinite alternate;}
    header h2 {font-size:1.4rem;font-style:italic;opacity:0.85;margin-top:10px;}
    @keyframes glow {
        from {text-shadow: 0 0 10px #ff00de,0 0 20px #ff00de;}
        to {text-shadow: 0 0 20px cyan,0 0 30px cyan;}
    }
    .container {max-width:1200px;margin:50px auto;padding:0 20px;}
    .grid {display:grid;grid-template-columns:repeat(auto-fit,minmax(320px,1fr));gap:30px;}
    .card {
        background: rgba(255,255,255,0.05);
        border-radius: 16px;box-shadow:0 4px 30px rgba(0,0,0,0.3);
        backdrop-filter: blur(10px);
        transform: translateY(20px);opacity:0;
        transition: transform 0.6s ease, opacity 0.6s ease;
    }
    .card.visible {transform: translateY(0);opacity:1;}
    .card:hover {transform: translateY(-8px);box-shadow:0 8px 40px rgba(255,0,200,0.3);}
    .card img {width:100%;display:block;}
    .card-content {padding:20px;}
    h2.section-title {color:#4facfe;margin-bottom:15px;font-size:1.5rem;}
    ul {padding-left:18px;font-size:1.05rem;} ul li {margin-bottom:10px;}
    .tabs {margin-bottom:15px;}
    .tab-button {
        background: rgba(255,255,255,0.08);
        border:1px solid rgba(255,255,255,0.2);
        padding:10px 16px;
        border-radius:8px 8px 0 0;
        margin-right:5px;cursor:pointer;color:#fff;
        transition: background 0.3s;
    }
    .tab-button.active {background: linear-gradient(90deg, #4facfe, #e738e7);}
    .tab-button:hover {background: rgba(255,255,255,0.15);}
    footer {
        background: rgba(20,20,40,0.9);
        padding:18px;text-align:center;
        border-top:1px solid rgba(255,255,255,0.1);
        font-size:0.95rem;
    }
    button, .vote-btn {
        background: linear-gradient(90deg, #4facfe, #e738e7);
        border:none;color:white;
        border-radius:6px;padding:8px 16px;
        cursor:pointer;font-weight:600;
        box-shadow: 0 0 10px rgba(255,0,200,0.4);
        transition: transform 0.2s ease, box-shadow 0.3s ease;
    }
    button:hover, .vote-btn:hover {
        transform: scale(1.05);
        box-shadow: 0 0 20px rgba(79,172,254,0.6), 0 0 30px rgba(231,56,231,0.6);
    }
    .event-photos {
    display: flex;
    gap: 15px;
    margin-top: 15px;
    }
    .event-photos img {
    width: 48%;
    border-radius: 12px;
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.4);
    object-fit: cover;
    height: 150px; /* fixes uniform height */
    }
    /* Modal backdrop */
    .modal {
    display: none; /* Hidden by default */
    position: fixed;
    z-index: 1500;
    padding-top: 60px;
    left: 0; top: 0;
    width: 100%; height: 100%;
    overflow: auto;
    background-color: rgba(0,0,0,0.9);
    }

    /* Modal content image */
    .modal-content {
    margin: auto;
    display: block;
    max-width: 90%;
    max-height: 80vh;
    border-radius: 12px;
    box-shadow: 0 0 30px #fff;
    }

    /* Caption text */
    #caption {
    margin: 15px auto;
    text-align: center;
    color: #ccc;
    font-size: 1.1rem;
    }

    /* Close button */
    .modal-close {
    position: absolute;
    top: 20px; right: 35px;
    color: white;
    font-size: 40px;
    font-weight: bold;
    cursor: pointer;
    user-select: none;
    }

    .modal-close:hover {
    color: #bbb;
    }

    /* Zoom pointer on hover */
    .event-photos img {
    cursor: zoom-in;
    }


</style>

<script>
document.addEventListener("DOMContentLoaded", () => {
    const cards = document.querySelectorAll('.card');
    const observer = new IntersectionObserver(entries => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.classList.add('visible');
                observer.unobserve(entry.target);
            }
        });
    }, { threshold: 0.15 });
    cards.forEach(card => observer.observe(card));
});
function openTab(evt, bookName) {
    var tabs = document.getElementsByClassName("tab-content");
    for (var i = 0; i < tabs.length; i++) tabs[i].style.display = "none";
    var buttons = document.getElementsByClassName("tab-button");
    for (var i = 0; i < buttons.length; i++) buttons[i].classList.remove("active");
    document.getElementById(bookName).style.display = "block";
    evt.currentTarget.classList.add("active");
}
function subscribe(event) {
    event.preventDefault();
    document.getElementById("subscribeMessage").style.display = "block";
    document.getElementById("subscribeMessage").innerText = "Thank you for subscribing! You'll get updates soon.";
    document.getElementById("subscribeForm").reset();
}
function openModal(imgElement) {
    var modal = document.getElementById("imgModal");
    var modalImg = document.getElementById("modalImage");
    var captionText = document.getElementById("caption");
    modal.style.display = "block";
    modalImg.src = imgElement.src;
    captionText.innerHTML = imgElement.alt || "";
}

// Close modal when clicking outside image or on close button
function closeModal() {
    var modal = document.getElementById("imgModal");
    modal.style.display = "none";
}

</script>
</head>

<body>
<form id="form1" runat="server">
    <nav>
        <div class="logo">MPE Book Club</div>
        <ul>
            <li><a href="#whatwedo">Our Passion</a></li>
            <li><a href="#whyjoin">Why Join Us?</a></li>
            <li><a href="#events">Events</a></li>
            <li><a href="#sciencefiction">Vote</a></li>
            <li><a href="#contact">Contact</a></li>
            <li><a href="#stayupdated">Subscribe</a></li>
        </ul>
    </nav>

    <header>
        <h1>Where Stories Spark New Adventures</h1>
        <h2>Dive into books, share ideas, and connect with fellow story lovers.</h2>
    </header>

    <div class="container">
        <div class="grid">
            <!-- Our Passion -->
            <section class="card" id="whatwedo">
                <img src="images/art_book.jpg" />
                <div class="card-content">
                    <h2 class="section-title">Our Passion</h2>
                    <ul>
                        <li>Join buzzing discussions and interactive meetups.</li>
                        <li>Explore our carefully curated monthly Book Picks.</li>
                        <li>Find thought-provoking reads to broaden your horizons.</li>
                        <li>Challenge your reading goals with exciting club events.</li>
                        <li>Meet like-minded people who share your love for reading.</li>
                        <li>Uncover fresh voices and undiscovered literary gems.</li>
                        <li>Have your say in a friendly, open-minded space.</li>
                    </ul>
                </div>
            </section>

            <!-- Why Join -->
            <section class="card" id="whyjoin">
                <img src="images/book_stack.jpg" />
                <div class="card-content">
                    <h2 class="section-title">Why Join Us?</h2>
                    <ul>
                        <li>Be first in line for exclusive author talks and signings.</li>
                        <li>Gain access to members-only events, gifts, and perks.</li>
                        <li>All levels welcome : bring only your passion for stories!</li>
                    </ul>
                </div>
            </section>

            <!-- Events with Launch Day Photos -->
            <section class="card" id="events">
                 <img src="images/cd_store.jpg" alt="Event Launch" />
                 <div class="card-content">
                    <h2 class="section-title">Next Big Events</h2>
                    <p><strong>Launch Date:</strong> 12th Aug 2025</p>
                    <p>Join MPE Book Club and be part of a community where every reader belongs!</p>
                    <div class="event-photos">
                        <img src="images/launch_photo1.jpeg" alt="Book Club Launch Day Photo 1" onclick="openModal(this)"/>
                        <img src="images/launch_photo2.jpeg" alt="Book Club Launch Day Photo 2" onclick="openModal(this)"/>
                    </div>
                    <!-- Modal container for zoomed image -->
                    <div id="imgModal" class="modal" onclick="closeModal()">
                    <span class="modal-close">&times;</span>
                    <img class="modal-content" id="modalImage" />
                        <div id="caption"></div>
                    </div>
                </div>
            </section>


            <!-- Contact -->
            <section class="card contact" id="contact">
                <div class="card-content">
                    <h2 class="section-title">Get in Touch</h2>
                    <p><a href="mailto:khushboo.kumari@intel.com">khushboo.kumari@intel.com</a></p>
                </div>
            </section>

            <!-- Science Fiction Tabs -->
            <section class="card" id="sciencefiction">
                <div class="card-content">
                    <h2 class="section-title">Science Fiction Picks</h2>
                    <div class="tabs">
                        <button class="tab-button active" onclick="openTab(event, 'book1')">Childhood's End</button>
                        <button class="tab-button" onclick="openTab(event, 'book2')">Project Hail Mary</button>
                        <button class="tab-button" onclick="openTab(event, 'book3')">Permutation City</button>
                    </div>
                    <div id="book1" class="tab-content" style="display:block;">
                        <h3>Childhood's End</h3>
                        <p>Arthur C. Clarke (1953): Peace-loving aliens promise utopia, endangering human identity and culture.</p>
                    </div>
                    <div id="book2" class="tab-content" style="display:none;">
                        <h3>Project Hail Mary</h3>
                        <p>Andy Weir (2021): A teacher wakes up in another star system, tasked with saving humanity without remembering his past.</p>
                    </div>
                    <div id="book3" class="tab-content" style="display:none;">
                        <h3>Permutation City</h3>
                        <p>Greg Egan (1994): Digital simulations challenge the boundaries of consciousness and reality.</p>
                    </div>
                </div>
            </section>

            <!-- Stay Updated -->
            <section class="card" id="stayupdated">
                <div class="card-content">
                    <h2 class="section-title">Stay Updated</h2>
                    <p>Subscribe to get updates about new books, events, and club news.</p>
                    <form id="subscribeForm" onsubmit="return subscribe(event)">
                        <input type="email" id="emailInput" placeholder="Enter your email" required
                               style="padding:8px; width:70%; border:none; border-radius:4px;" />
                        <button type="submit">Subscribe</button>
                    </form>
                    <p id="subscribeMessage" style="margin-top:10px; color: #4facfe; display:none;"></p>
                </div>
            </section>
        </div>
    </div>

    <footer>
        &copy; 2025 MPE Book Club | Embrace the Future of Reading
    </footer>
</form>
</body>
</html>
