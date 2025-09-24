using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text;

public partial class BookClubPage : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["MPEBookClub"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadVoteCounts();
            BindGrid();
        }
    }

    // Voting feature - update BookVotes table
    protected void Vote_Click(object sender, EventArgs e)
    {
        var btn = (System.Web.UI.WebControls.Button)sender;
        int bookId = int.Parse(btn.CommandArgument);
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            conn.Open();
            SqlCommand cmd = new SqlCommand("UPDATE BookVotes SET VoteCount = VoteCount + 1 WHERE BookId=@id", conn);
            cmd.Parameters.AddWithValue("@id", bookId);
            cmd.ExecuteNonQuery();
        }
        LoadVoteCounts();
    }

    private void LoadVoteCounts()
    {
        int c1 = 0, c2 = 0, c3 = 0;
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            conn.Open();
            SqlCommand cmd = new SqlCommand("SELECT BookId, VoteCount FROM BookVotes", conn);
            using (var r = cmd.ExecuteReader())
            {
                while (r.Read())
                {
                    int id = r.GetInt32(0);
                    int count = r.GetInt32(1);
                    switch (id)
                    {
                        case 1:
                            c1 = count;
                            lblCount1.Text = c1 + " votes";
                            break;
                        case 2:
                            c2 = count;
                            lblCount2.Text = c2 + " votes";
                            break;
                        case 3:
                            c3 = count;
                            lblCount3.Text = c3 + " votes";
                            break;
                    }
                }
            }
        }
        RenderVoteChart(c1, c2, c3);
    }

    private void RenderVoteChart(int v1, int v2, int v3)
    {
        int max = Math.Max(v1, Math.Max(v2, v3));
        if (max == 0) max = 1;
        StringBuilder sb = new StringBuilder();
        sb.Append("<div style='margin-top:20px;'>");
        sb.Append(RenderBar("Childhood's End", v1, max));
        sb.Append(RenderBar("Project Hail Mary", v2, max));
        sb.Append(RenderBar("Permutation City", v3, max));
        sb.Append("</div>");
        VoteChartContainer.Text = sb.ToString();
    }

    private string RenderBar(string name, int count, int max)
    {
        int percent = (int)((count * 100) / max);
        return "<div style='margin-bottom:10px;'><strong>" + name + ":</strong> " + count + " votes" +
               "<div style='background:#ddd;width:100%;height:20px;border-radius:10px;overflow:hidden;'>" +
               "<div style='width:" + percent + "%;background:#6d4ced;height:100%;border-radius:10px;'></div></div></div>";
    }

    // Suggestions feature
    protected void Suggest_Click(object sender, EventArgs e)
    {
        string suggestion = txtSuggestion.Text.Trim();
        if (string.IsNullOrEmpty(suggestion))
        {
            lblSuggestBookMsg.ForeColor = System.Drawing.Color.Red;
            lblSuggestBookMsg.Text = "Please enter a valid title.";
            return;
        }
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            conn.Open();
            SqlCommand cmd = new SqlCommand("INSERT INTO BookSuggestions (SuggestionText) VALUES (@text)", conn);
            cmd.Parameters.AddWithValue("@text", suggestion);
            cmd.ExecuteNonQuery();
        }
        lblSuggestBookMsg.ForeColor = System.Drawing.Color.Green;
        lblSuggestBookMsg.Text = "Thanks! Your suggestion has been recorded.";
        txtSuggestion.Text = "";
    }

    // Books Management CRUD
    private void BindGrid()
    {
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string query = "SELECT BookID, Title, Author FROM Books";
            SqlDataAdapter da = new SqlDataAdapter(query, conn);
            DataTable dt = new DataTable();
            da.Fill(dt);
            BooksGridView.DataSource = dt;
            BooksGridView.DataBind();
        }
    }

    protected void btnAddBook_Click(object sender, EventArgs e)
    {
        string title = txtTitle.Text.Trim();
        string author = txtAuthor.Text.Trim();

        if (!string.IsNullOrEmpty(title) && !string.IsNullOrEmpty(author))
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "INSERT INTO Books (Title, Author) VALUES (@Title, @Author)";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Title", title);
                    cmd.Parameters.AddWithValue("@Author", author);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            txtTitle.Text = "";
            txtAuthor.Text = "";
            BindGrid();
        }
    }

    protected void BooksGridView_RowEditing(object sender, System.Web.UI.WebControls.GridViewEditEventArgs e)
    {
        BooksGridView.EditIndex = e.NewEditIndex;
        BindGrid();
    }

    protected void BooksGridView_RowCancelingEdit(object sender, System.Web.UI.WebControls.GridViewCancelEditEventArgs e)
    {
        BooksGridView.EditIndex = -1;
        BindGrid();
    }

    protected void BooksGridView_RowUpdating(object sender, System.Web.UI.WebControls.GridViewUpdateEventArgs e)
    {
        int bookId = Convert.ToInt32(BooksGridView.DataKeys[e.RowIndex].Value);
        string title = ((System.Web.UI.WebControls.TextBox)BooksGridView.Rows[e.RowIndex].Cells[1].Controls[0]).Text.Trim();
        string author = ((System.Web.UI.WebControls.TextBox)BooksGridView.Rows[e.RowIndex].Cells[2].Controls[0]).Text.Trim();

        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string query = "UPDATE Books SET Title=@Title, Author=@Author WHERE BookID=@BookID";
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@Title", title);
                cmd.Parameters.AddWithValue("@Author", author);
                cmd.Parameters.AddWithValue("@BookID", bookId);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }
        BooksGridView.EditIndex = -1;
        BindGrid();
    }

    protected void BooksGridView_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
    {
        int bookId = Convert.ToInt32(BooksGridView.DataKeys[e.RowIndex].Value);
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string query = "DELETE FROM Books WHERE BookID=@BookID";
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@BookID", bookId);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }
        BindGrid();
    }
}
