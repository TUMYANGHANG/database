Imports Oracle.ManagedDataAccess.Client

Namespace BasicForms
Partial Public Class TicketDetails
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            BindBookingDropdown()
            BindGrid()
        End If
    End Sub

    Private Sub BindBookingDropdown()
        Dim dt = OracleHelper.ExecuteQuery("SELECT BOOKING_ID FROM BOOKING ORDER BY BOOKING_ID")
        ddlNewBooking.DataSource = dt
        ddlNewBooking.DataBind()
    End Sub

    Private Sub BindGrid()
        GridView1.DataSource = OracleHelper.ExecuteQuery("SELECT TICKET_ID, BOOKING_ID, TICKET_ISSUED_TIME, TICKET_STATUS FROM TICKET ORDER BY TICKET_ID")
        GridView1.DataBind()
    End Sub

    Protected Sub GridView1_RowDataBound(sender As Object, e As GridViewRowEventArgs)
        If e.Row.RowType = DataControlRowType.DataRow AndAlso (e.Row.RowState And DataControlRowState.Edit) = DataControlRowState.Edit Then
            Dim ddl = CType(e.Row.FindControl("ddlBooking"), DropDownList)
            If ddl IsNot Nothing Then
                ddl.DataSource = OracleHelper.ExecuteQuery("SELECT BOOKING_ID FROM BOOKING ORDER BY BOOKING_ID")
                ddl.DataBind()
                Dim dr = CType(e.Row.DataItem, Data.DataRowView)
                If dr IsNot Nothing Then ddl.SelectedValue = dr("BOOKING_ID").ToString()
            End If
        End If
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
        Dim bookingId = CType(row.FindControl("ddlBooking"), DropDownList).SelectedValue
        Dim issuedTime = CType(row.FindControl("txtIssuedTime"), TextBox).Text
        Dim st = CType(row.FindControl("txtStatus"), TextBox).Text
        OracleHelper.ExecuteNonQuery("UPDATE TICKET SET BOOKING_ID=:b, TICKET_ISSUED_TIME=TO_TIMESTAMP(:t,'YYYY-MM-DD HH24:MI:SS'), TICKET_STATUS=:s WHERE TICKET_ID=:id",
            New OracleParameter("b", Integer.Parse(bookingId)),
            New OracleParameter("t", If(String.IsNullOrEmpty(issuedTime), DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"), issuedTime)),
            New OracleParameter("s", If(String.IsNullOrEmpty(st), DBNull.Value, CObj(st))),
            New OracleParameter("id", id))
        GridView1.EditIndex = -1
        BindGrid()
        lblMessage.Text = "Updated."
    End Sub

    Protected Sub GridView1_RowDeleting(sender As Object, e As GridViewDeleteEventArgs)
        OracleHelper.ExecuteNonQuery("DELETE FROM TICKET WHERE TICKET_ID=:id", New OracleParameter("id", GridView1.DataKeys(e.RowIndex).Value))
        BindGrid()
        lblMessage.Text = "Deleted."
    End Sub

    Protected Sub btnInsert_Click(sender As Object, e As EventArgs)
        Dim bookingId = ddlNewBooking.SelectedValue
        Dim sql = "INSERT INTO TICKET (TICKET_ID, TICKET_ISSUED_TIME, TICKET_STATUS, BOOKING_ID) " &
            "SELECT NVL(MAX(TICKET_ID),0)+1, SYSTIMESTAMP, :s, :b FROM TICKET"
        OracleHelper.ExecuteNonQuery(sql,
            New OracleParameter("s", If(String.IsNullOrEmpty(txtNewStatus.Text), "Issued", txtNewStatus.Text)),
            New OracleParameter("b", Integer.Parse(bookingId)))
        txtNewStatus.Text = "Issued"
        BindGrid()
        lblMessage.Text = "Ticket added."
    End Sub
End Class
End Namespace
