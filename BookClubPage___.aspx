<%@ Page Language="C#" AutoEventWireup="true" CodeFile="BookClubPage.aspx.cs" Inherits="BookClubPage" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
<meta charset="utf-8" />
<title>MPE Book Club : Future of Reading</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<style>
    /* Your existing styles */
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
    .container {max-width:1200px;margin:50px auto;padding:0 20px;}
    .grid {display:grid;grid-template-columns:repeat(auto-fit,minmax(320px,1fr));gap:30px;}
    .card {
        background: rgba(255,255,255,0.05);
        border-radius: 16px;box-shadow:0 4px 30px rgba(0,0,0,0.3);
        backdrop-filter: blur(10px);
        transform: translateY(20px);opacity:0;
        transition: transform 0.6s ease, opacity 0.6s ease;
        color: white;
    }
    .card.visible {transform: translateY(0);opacity:1;}
    .card:hover {transform: translateY(-8px);box-shadow:0 8px 40px rgba(255,0,200,0.3);}
    .card img {width:100%;display:block;}
    .card-content {padding:20px;}
    h2.section-title {color:#4facfe;margin-bottom:15px;font-size:1.5rem;}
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
    button, .vote-btn {
        background: linear-gradient(90deg, #4facfe, #e738e7);
        border:none;color:white;
        border-radius:6px;padding:8px 16px;
        cursor:pointer;font-weight:600;
        box-shadow: 0 0 10px rgba(255,0,200,0.4);
        transition: transform 0.2s ease, box-shadow 0.3s ease;
        margin-bottom: 10px;
    }
    button:hover, .vote-btn:hover {
        transform: scale(1.05);
        box-shadow: 0 0 20px rgba(79,172,254,0.6), 0 0 30px rgba(231,56,231,0.6);
    }
    .input-box {
        padding: 8px;
        width: 70%;
        margin-bottom: 10px;
        border-radius: 4px;
        border: none;
    }
    .gridview {
        width: 100%;
        border-collapse: collapse;
        margin-bottom: 30px;
        color: white;
    }
    .gridview th, .gridview td {
        border: 1px solid #ddd;
        padding: 8px;
        background: rgba(20,20,40,0.7);
    }
    .gridview th {
        background: linear-gradient(90deg, #4facfe, #e738e7);
        font-weight: bold;
    }
    .gridview tr:hover {
        background-color: rgba(255, 0, 200, 0.3);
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
            <li><a href="#vote">Vote</a></li>
            <li><a href="#managebooks">Manage Books</a></li>
            <li><a href="#suggestions">Suggest a Book</a></li>
            <li><a href="#stayupdated">Subscribe</a></li>
            <li><a href="#contact">Contact</a></li>
        </ul>
    </nav>

    <header>
        <h1>Where Stories Spark New Adventures</h1>
        <h2>Dive into books, share ideas, and connect with fellow story lovers.</h2>
    </header>

    <div class="container">
        <div class="grid">
            <!-- Your existing content sections like Our Passion, Why Join, Events -->

            <!-- Vote Section -->
            <section class="card" id="vote">
                <div class="card-content">
                    <h2 class="section-title">Vote for Your Favorite Book</h2>
                    <asp:Button ID="btnVote1" runat="server" Text="Vote Childhood's End" CommandArgument="1" OnClick="Vote_Click" CssClass="vote-btn" />
                    <asp:Label ID="lblCount1" runat="server" Text="0 votes" Style="margin-left:10px; color:#4facfe;"></asp:Label>
                    <br /><br />
                    <asp:Button ID="btnVote2" runat="server" Text="Vote Project Hail Mary" CommandArgument="2" OnClick="Vote_Click" CssClass="vote-btn" />
                    <asp:Label ID="lblCount2" runat="server" Text="0 votes" Style="margin-left:10px; color:#4facfe;"></asp:Label>
                    <br /><br />
                    <asp:Button ID="btnVote3" runat="server" Text="Vote Permutation City" CommandArgument="3" OnClick="Vote_Click" CssClass="vote-btn" />
                    <asp:Label ID="lblCount3" runat="server" Text="0 votes" Style="margin-left:10px; color:#4facfe;"></asp:Label>
                    <asp:Literal ID="VoteChartContainer" runat="server"></asp:Literal>
                </div>
            </section>

            <!-- Book Management Section -->
            <section class="card" id="managebooks" style="grid-column: 1 / -1;">
                <div class="card-content">
                    <h2 class="section-title">Manage Books</h2>
                    <asp:GridView ID="BooksGridView" runat="server" AutoGenerateColumns="false" DataKeyNames="BookID"
                        OnRowEditing="BooksGridView_RowEditing" OnRowCancelingEdit="BooksGridView_RowCancelingEdit"
                        OnRowUpdating="BooksGridView_RowUpdating" OnRowDeleting="BooksGridView_RowDeleting"
                        CssClass="gridview">
                        <Columns>
                            <asp:BoundField DataField="BookID" HeaderText="ID" ReadOnly="true" />
                            <asp:BoundField DataField="Title" HeaderText="Title" />
                            <asp:BoundField DataField="Author" HeaderText="Author" />
                            <asp:CommandField ShowEditButton="true" ShowDeleteButton="true" />
                        </Columns>
                    </asp:GridView>

                    <h3>Add New Book</h3>
                    Title: <asp:TextBox ID="txtTitle" runat="server" CssClass="input-box"></asp:TextBox><br />
                    Author: <asp:TextBox ID="txtAuthor" runat="server" CssClass="input-box"></asp:TextBox><br />
                    <asp:Button ID="btnAddBook" runat="server" Text="Add" OnClick="btnAddBook_Click" CssClass="vote-btn" />
                </div>
            </section>

            <!-- Suggestion Section -->
            <section class="card" id="suggestions">
                <div class="card-content">
                    <h2 class="section-title">Suggest a Book</h2>
                    <asp:TextBox ID="txtSuggestion" runat="server" CssClass="input-box" Placeholder="Enter book title here"></asp:TextBox><br />
                    <asp:Button ID="btnSuggest" runat="server" Text="Submit Suggestion" OnClick="Suggest_Click" CssClass="vote-btn" />
                    <asp:Label ID="lblSuggestBookMsg" runat="server" Text="" />
                </div>
            </section>

            <!-- Stay Updated Section -->
            <section class="card" id="stayupdated">
                <div class="card-content">
                    <h2 class="section-title">Stay Updated</h2>
                    <form id="subscribeForm" onsubmit="return subscribe(event)">
                        <input type="email" id="emailInput" placeholder="Enter your email" required
                               style="padding:8px; width:70%; border:none; border-radius:4px;" />
                        <button type="submit">Subscribe</button>
                    </form>
                    <p id="subscribeMessage" style="margin-top:10px; color: #4facfe; display:none;"></p>
                </div>
            </section>
            
            <!-- Other existing sections like Contact -->
        </div>
    </div>

    <footer>
        &copy; 2025 MPE Book Club | Embrace the Future of Reading
    </footer>

</form>
<script>
    function subscribe(event) {
        event.preventDefault();
        document.getElementById("subscribeMessage").style.display = "block";
        document.getElementById("subscribeMessage").innerText = "Thank you for subscribing! You'll get updates soon.";
        document.getElementById("subscribeForm").reset();
    }
</script>
</body>
</html>
