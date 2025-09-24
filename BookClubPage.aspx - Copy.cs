using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Text;

public partial class BookClubPage : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["BookClubDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) LoadVoteCounts();
    }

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
            var r = cmd.ExecuteReader();
            while (r.Read())
            {
                switch (r.GetInt32(0))
                {
                    case 1: c1 = r.GetInt32(1); lblCount1.Text = $"{c1} votes"; break;
                    case 2: c2 = r.GetInt32(1); lblCount2.Text = $"{c2} votes"; break;
                    case 3: c3 = r.GetInt32(1); lblCount3.Text = $"{c3} votes"; break;
                }
            }
        }
        RenderVoteChart(c1, c2, c3);
    }

    private void RenderVoteChart(int v1, int v2, int v3)
    {
        int max = Math.Max(v1, Math.Max(v2, v3));
        max = max == 0 ? 1 : max;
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
        return $"<div style='margin-bottom:10px;'><strong>{name}:</strong> {count} votes" +
               $"<div style='background:#ddd;width:100%;height:20px;border-radius:10px;overflow:hidden;'>" +
               $"<div style='width:{percent}%;background:#6d4ced;height:100%;border-radius:10px;'></div></div></div>";
    }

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
            SqlCommand cmd = new SqlCommand("INSERT INTO BookSuggestions (SuggestionText, SubmittedOn) VALUES (@text, GETDATE())", conn);
            cmd.Parameters.AddWithValue("@text", suggestion);
            cmd.ExecuteNonQuery();
        }
        lblSuggestBookMsg.ForeColor = System.Drawing.Color.Green;
        lblSuggestBookMsg.Text = "Thanks! Your suggestion has been recorded.";
        txtSuggestion.Text = "";
    }
}
