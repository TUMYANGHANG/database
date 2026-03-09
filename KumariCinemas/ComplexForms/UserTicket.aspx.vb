Imports System.Data
Imports Oracle.ManagedDataAccess.Client

Namespace ComplexForms
Partial Public Class UserTicket
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then BindUserList()
    End Sub

    Private Sub BindUserList()
        ddlUser.DataSource = OracleHelper.ExecuteQuery("SELECT USER_ID, USER_FULL_NAME FROM USERS ORDER BY USER_FULL_NAME")
        ddlUser.DataBind()
        ddlUser.Items.Insert(0, New ListItem("-- Select User --", "0"))
    End Sub

    Protected Sub ddlUser_SelectedIndexChanged(sender As Object, e As EventArgs)
        Dim userId = ddlUser.SelectedValue
        If String.IsNullOrEmpty(userId) OrElse userId = "0" Then
            pnlUserDetail.Visible = False
            GridViewTickets.DataSource = Nothing
            GridViewTickets.DataBind()
            Return
        End If
        Dim dtUser = OracleHelper.ExecuteQuery("SELECT USER_ID, USER_FULL_NAME, EMAIL_ADDRESS, USER_ADDRESS, CONTACT_NUMBER FROM USERS WHERE USER_ID=:id", New OracleParameter("id", Integer.Parse(userId)))
        If dtUser.Rows.Count > 0 Then
            pnlUserDetail.Visible = True
            DetailsViewUser.DataSource = dtUser
            DetailsViewUser.DataBind()
        Else
            pnlUserDetail.Visible = False
        End If
        ' Tickets bought in last 6 months: BookingInfo + Booking + Ticket + Payment (Paid)
        Dim sqlTickets = "SELECT T.TICKET_ID, T.TICKET_ISSUED_TIME, T.TICKET_STATUS, S.SHOW_DATE, S.SHOW_START_TIME, S.SHOW_TICKET_PRICE, M.MOVIE_TITLE " &
            "FROM BOOKINGINFO BI JOIN BOOKING B ON BI.BOOKING_ID = B.BOOKING_ID JOIN TICKET T ON T.BOOKING_ID = B.BOOKING_ID " &
            "JOIN PAYMENT P ON P.BOOKING_ID = B.BOOKING_ID AND P.PAYMENT_STATUS = 'Paid' " &
            "JOIN SHOWTBL S ON BI.SHOW_ID = S.SHOW_ID JOIN SHOWINFO SI ON SI.SHOW_ID = S.SHOW_ID AND SI.HALL_ID = B.BOOKING_ID " &
            "JOIN MOVIE M ON SI.MOVIE_ID = M.MOVIE_ID WHERE BI.USER_ID = :uid AND S.SHOW_DATE >= ADD_MONTHS(SYSDATE, -6) ORDER BY T.TICKET_ISSUED_TIME DESC"
        ' Fix: ShowInfo links hall_id, movie_id, show_id. We don't have direct show->movie in BookingInfo. So: BI has user_id, booking_id, show_id. B has booking_id, seat_id. So we have show_id from BI. Get movie from ShowInfo for that show (any hall). Simpler: BI -> SHOWTBL, SHOWINFO (show_id) -> MOVIE.
        sqlTickets = "SELECT T.TICKET_ID, T.TICKET_ISSUED_TIME, T.TICKET_STATUS, S.SHOW_DATE, S.SHOW_START_TIME, S.SHOW_TICKET_PRICE, M.MOVIE_TITLE " &
            "FROM BOOKINGINFO BI JOIN BOOKING B ON BI.BOOKING_ID = B.BOOKING_ID JOIN TICKET T ON T.BOOKING_ID = B.BOOKING_ID " &
            "JOIN PAYMENT P ON P.BOOKING_ID = B.BOOKING_ID AND P.PAYMENT_STATUS = 'Paid' " &
            "JOIN SHOWTBL S ON BI.SHOW_ID = S.SHOW_ID " &
            "JOIN SHOWINFO SI ON SI.SHOW_ID = S.SHOW_ID " &
            "JOIN MOVIE M ON SI.MOVIE_ID = M.MOVIE_ID WHERE BI.USER_ID = :uid AND S.SHOW_DATE >= ADD_MONTHS(SYSDATE, -6) ORDER BY T.TICKET_ISSUED_TIME DESC"
        Dim dtTickets = OracleHelper.ExecuteQuery(sqlTickets, New OracleParameter("uid", Integer.Parse(userId)))
        GridViewTickets.DataSource = dtTickets
        GridViewTickets.DataBind()
    End Sub
End Class
End Namespace
