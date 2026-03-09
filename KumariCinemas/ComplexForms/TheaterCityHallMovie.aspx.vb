Imports Oracle.ManagedDataAccess.Client

Namespace ComplexForms
Partial Public Class TheaterCityHallMovie
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then BindHallList()
    End Sub

    Private Sub BindHallList()
        Dim dt = OracleHelper.ExecuteQuery("SELECT H.HALL_ID, C.CINEMA_TITLE || ' - ' || H.HALL_NAME AS HALL_DISPLAY FROM HALL H JOIN CINEMA C ON H.CINEMA_ID = C.CINEMA_ID ORDER BY C.CINEMA_TITLE, H.HALL_NAME")
        ddlHall.DataSource = dt
        ddlHall.DataValueField = "HALL_ID"
        ddlHall.DataTextField = "HALL_DISPLAY"
        ddlHall.DataBind()
        ddlHall.Items.Insert(0, New ListItem("-- Select Hall --", "0"))
    End Sub

    Protected Sub ddlHall_SelectedIndexChanged(sender As Object, e As EventArgs)
        Dim hallId = ddlHall.SelectedValue
        If String.IsNullOrEmpty(hallId) OrElse hallId = "0" Then
            GridView1.DataSource = Nothing
            GridView1.DataBind()
            Return
        End If
        Dim sql = "SELECT M.MOVIE_TITLE, M.MOVIE_GENRE, M.AUDIO_LANGUAGE, S.SHOW_ID, S.SHOW_DATE, S.SHOW_START_TIME, S.SHOW_TICKET_PRICE, S.IS_HOLIDAY, S.IS_NEW_RELEASE " &
            "FROM SHOWINFO SI JOIN MOVIE M ON SI.MOVIE_ID = M.MOVIE_ID JOIN SHOWTBL S ON SI.SHOW_ID = S.SHOW_ID WHERE SI.HALL_ID = :hid ORDER BY S.SHOW_DATE, S.SHOW_START_TIME"
        GridView1.DataSource = OracleHelper.ExecuteQuery(sql, New OracleParameter("hid", Integer.Parse(hallId)))
        GridView1.DataBind()
    End Sub
End Class
End Namespace
