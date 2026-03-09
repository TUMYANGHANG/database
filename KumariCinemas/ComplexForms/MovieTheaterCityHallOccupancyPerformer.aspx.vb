Imports Oracle.ManagedDataAccess.Client

Namespace ComplexForms
Partial Public Class MovieTheaterCityHallOccupancyPerformer
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then BindMovieList()
    End Sub

    Private Sub BindMovieList()
        ddlMovie.DataSource = OracleHelper.ExecuteQuery("SELECT MOVIE_ID, MOVIE_TITLE FROM MOVIE ORDER BY MOVIE_TITLE")
        ddlMovie.DataBind()
        ddlMovie.Items.Insert(0, New ListItem("-- Select Movie --", "0"))
    End Sub

    Protected Sub ddlMovie_SelectedIndexChanged(sender As Object, e As EventArgs)
        Dim movieId = ddlMovie.SelectedValue
        If String.IsNullOrEmpty(movieId) OrElse movieId = "0" Then
            GridView1.DataSource = Nothing
            GridView1.DataBind()
            Return
        End If
        ' Top 3 halls by occupancy % for this movie. Occupancy = (paid ticket count for that movie in that hall) / hall capacity * 100.
        ' Paid tickets: Payment.PAYMENT_STATUS='Paid', join Booking -> BookingInfo (show_id), ShowInfo (hall_id, movie_id, show_id). So for each (movie_id, hall_id) count paid bookings, then divide by hall seat_capacity.
        Dim sql = "SELECT * FROM (" &
            "SELECT C.CINEMA_TITLE, H.HALL_NAME, H.SEAT_CAPACITY, COUNT(DISTINCT T.TICKET_ID) AS PAID_TICKETS, " &
            "ROUND(COUNT(DISTINCT T.TICKET_ID) * 100.0 / NULLIF(H.SEAT_CAPACITY, 0), 2) AS OCCUPANCY_PCT " &
            "FROM SHOWINFO SI JOIN HALL H ON SI.HALL_ID = H.HALL_ID JOIN CINEMA C ON H.CINEMA_ID = C.CINEMA_ID " &
            "JOIN BOOKINGINFO BI ON BI.SHOW_ID = SI.SHOW_ID JOIN BOOKING B ON B.BOOKING_ID = BI.BOOKING_ID " &
            "JOIN TICKET T ON T.BOOKING_ID = B.BOOKING_ID JOIN PAYMENT P ON P.BOOKING_ID = B.BOOKING_ID AND P.PAYMENT_STATUS = 'Paid' " &
            "WHERE SI.MOVIE_ID = :mid GROUP BY C.CINEMA_TITLE, H.HALL_ID, H.HALL_NAME, H.SEAT_CAPACITY ORDER BY OCCUPANCY_PCT DESC" &
            ") WHERE ROWNUM <= 3"
        GridView1.DataSource = OracleHelper.ExecuteQuery(sql, New OracleParameter("mid", Integer.Parse(movieId)))
        GridView1.DataBind()
    End Sub
End Class
End Namespace
