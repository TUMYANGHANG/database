Imports Oracle.ManagedDataAccess.Client

Namespace BasicForms
Partial Public Class MovieDetails
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then BindGrid()
    End Sub

    Private Sub BindGrid()
        GridView1.DataSource = OracleHelper.ExecuteQuery("SELECT MOVIE_ID, MOVIE_TITLE, MOVIE_DURATION, AUDIO_LANGUAGE, MOVIE_GENRE, RELEASE_DATE, CONTENT_RATING, MOVIE_STATUS FROM MOVIE ORDER BY MOVIE_ID")
        GridView1.DataBind()
    End Sub

    Protected Sub GridView1_RowEditing(sender As Object, e As GridViewEditEventArgs)
        GridView1.EditIndex = e.NewEditIndex
        BindGrid()
    End Sub

    Protected Sub GridView1_RowCancelingEdit(sender As Object, e As GridViewCancelEditEventArgs)
        GridView1.EditIndex = -1
        BindGrid()
    End Sub

    Protected Sub GridView1_RowUpdating(sender As Object, e As GridViewUpdateEventArgs)
        Dim row = GridView1.Rows(e.RowIndex)
        Dim id = GridView1.DataKeys(e.RowIndex).Value
        Dim title = CType(row.FindControl("txtTitle"), TextBox).Text
        Dim dur = CType(row.FindControl("txtDuration"), TextBox).Text
        Dim lang = CType(row.FindControl("txtLang"), TextBox).Text
        Dim genre = CType(row.FindControl("txtGenre"), TextBox).Text
        Dim relDate = CType(row.FindControl("txtReleaseDate"), TextBox).Text
        Dim st = CType(row.FindControl("txtStatus"), TextBox).Text
        OracleHelper.ExecuteNonQuery("UPDATE MOVIE SET MOVIE_TITLE=:t, MOVIE_DURATION=:d, AUDIO_LANGUAGE=:l, MOVIE_GENRE=:g, RELEASE_DATE=TO_DATE(:r,'YYYY-MM-DD'), MOVIE_STATUS=:s WHERE MOVIE_ID=:id",
            New OracleParameter("t", title),
            New OracleParameter("d", If(String.IsNullOrEmpty(dur), DBNull.Value, CObj(Integer.Parse(dur)))),
            New OracleParameter("l", If(String.IsNullOrEmpty(lang), DBNull.Value, CObj(lang))),
            New OracleParameter("g", If(String.IsNullOrEmpty(genre), DBNull.Value, CObj(genre))),
            New OracleParameter("r", If(String.IsNullOrEmpty(relDate), DBNull.Value, CObj(relDate))),
            New OracleParameter("s", If(String.IsNullOrEmpty(st), DBNull.Value, CObj(st))),
            New OracleParameter("id", id))
        GridView1.EditIndex = -1
        BindGrid()
        lblMessage.Text = "Updated."
    End Sub

    Protected Sub GridView1_RowDeleting(sender As Object, e As GridViewDeleteEventArgs)
        OracleHelper.ExecuteNonQuery("DELETE FROM MOVIE WHERE MOVIE_ID=:id", New OracleParameter("id", GridView1.DataKeys(e.RowIndex).Value))
        BindGrid()
        lblMessage.Text = "Deleted."
    End Sub

    Protected Sub btnInsert_Click(sender As Object, e As EventArgs)
        Dim title = txtNewTitle.Text.Trim()
        If String.IsNullOrEmpty(title) Then lblMessage.Text = "Title required." : Return
        Dim sql = "INSERT INTO MOVIE (MOVIE_ID, MOVIE_TITLE, MOVIE_DURATION, AUDIO_LANGUAGE, MOVIE_GENRE, RELEASE_DATE, MOVIE_STATUS) " &
            "SELECT NVL(MAX(MOVIE_ID),0)+1, :t, :d, :l, :g, TO_DATE(:r,'YYYY-MM-DD'), :s FROM MOVIE"
        OracleHelper.ExecuteNonQuery(sql,
            New OracleParameter("t", title),
            New OracleParameter("d", If(String.IsNullOrEmpty(txtNewDuration.Text), DBNull.Value, CObj(Integer.Parse(txtNewDuration.Text)))),
            New OracleParameter("l", If(String.IsNullOrEmpty(txtNewLang.Text), DBNull.Value, CObj(txtNewLang.Text))),
            New OracleParameter("g", If(String.IsNullOrEmpty(txtNewGenre.Text), DBNull.Value, CObj(txtNewGenre.Text))),
            New OracleParameter("r", If(String.IsNullOrEmpty(txtNewReleaseDate.Text), DBNull.Value, CObj(txtNewReleaseDate.Text))),
            New OracleParameter("s", If(String.IsNullOrEmpty(txtNewStatus.Text), "Now Showing", txtNewStatus.Text)))
        txtNewTitle.Text = "" : txtNewDuration.Text = "" : txtNewLang.Text = "" : txtNewGenre.Text = "" : txtNewReleaseDate.Text = "" : txtNewStatus.Text = "Now Showing"
        BindGrid()
        lblMessage.Text = "Movie added."
    End Sub
End Class
End Namespace
