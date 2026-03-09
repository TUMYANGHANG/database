Imports Oracle.ManagedDataAccess.Client

Namespace BasicForms
Partial Public Class ShowtimesDetails
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then BindGrid()
    End Sub

    Private Sub BindGrid()
        GridView1.DataSource = OracleHelper.ExecuteQuery("SELECT SHOW_ID, SHOW_DATE, SHOW_START_TIME, SHOW_TICKET_PRICE, IS_HOLIDAY, IS_NEW_RELEASE FROM SHOWTBL ORDER BY SHOW_ID")
        GridView1.DataBind()
    End Sub

    Protected Sub GridView1_RowEditing(sender As Object, e As GridViewEditEventArgs)
        GridView1.EditIndex = e.NewEditIndex
        BindGrid()
        Dim row = GridView1.Rows(GridView1.EditIndex)
        Dim dt = CType(GridView1.DataSource, Data.DataTable)
        If dt IsNot Nothing AndAlso GridView1.EditIndex < dt.Rows.Count Then
            Dim dr = dt.Rows(GridView1.EditIndex)
            CType(row.FindControl("ddlHoliday"), DropDownList).SelectedValue = dr("IS_HOLIDAY").ToString().Trim()
            CType(row.FindControl("ddlNewRelease"), DropDownList).SelectedValue = dr("IS_NEW_RELEASE").ToString().Trim()
        End If
    End Sub

    Protected Sub GridView1_RowCancelingEdit(sender As Object, e As GridViewCancelEditEventArgs)
        GridView1.EditIndex = -1
        BindGrid()
    End Sub

    Protected Sub GridView1_RowUpdating(sender As Object, e As GridViewUpdateEventArgs)
        Dim row = GridView1.Rows(e.RowIndex)
        Dim id = GridView1.DataKeys(e.RowIndex).Value
        Dim showDate = CType(row.FindControl("txtShowDate"), TextBox).Text
        Dim startTime = CType(row.FindControl("txtStartTime"), TextBox).Text
        Dim price = CType(row.FindControl("txtPrice"), TextBox).Text
        Dim holiday = CType(row.FindControl("ddlHoliday"), DropDownList).SelectedValue
        Dim newRel = CType(row.FindControl("ddlNewRelease"), DropDownList).SelectedValue
        OracleHelper.ExecuteNonQuery("UPDATE SHOWTBL SET SHOW_DATE=TO_DATE(:d,'YYYY-MM-DD'), SHOW_START_TIME=TO_TIMESTAMP(:t,'YYYY-MM-DD HH24:MI:SS'), SHOW_TICKET_PRICE=:p, IS_HOLIDAY=:h, IS_NEW_RELEASE=:nr WHERE SHOW_ID=:id",
            New OracleParameter("d", showDate),
            New OracleParameter("t", If(String.IsNullOrEmpty(startTime), showDate & " 00:00:00", startTime)),
            New OracleParameter("p", Decimal.Parse(price)),
            New OracleParameter("h", holiday),
            New OracleParameter("nr", newRel),
            New OracleParameter("id", id))
        GridView1.EditIndex = -1
        BindGrid()
        lblMessage.Text = "Updated."
    End Sub

    Protected Sub GridView1_RowDeleting(sender As Object, e As GridViewDeleteEventArgs)
        OracleHelper.ExecuteNonQuery("DELETE FROM SHOWTBL WHERE SHOW_ID=:id", New OracleParameter("id", GridView1.DataKeys(e.RowIndex).Value))
        BindGrid()
        lblMessage.Text = "Deleted."
    End Sub

    Protected Sub btnInsert_Click(sender As Object, e As EventArgs)
        Dim d = txtNewShowDate.Text
        Dim t = txtNewStartTime.Text
        If String.IsNullOrEmpty(d) Then lblMessage.Text = "Show date required." : Return
        If String.IsNullOrEmpty(t) Then t = d & " 10:00:00"
        Dim sql = "INSERT INTO SHOWTBL (SHOW_ID, SHOW_DATE, SHOW_START_TIME, SHOW_TICKET_PRICE, IS_HOLIDAY, IS_NEW_RELEASE) " &
            "SELECT NVL(MAX(SHOW_ID),0)+1, TO_DATE(:d,'YYYY-MM-DD'), TO_TIMESTAMP(:t,'YYYY-MM-DD HH24:MI:SS'), :p, :h, :nr FROM SHOWTBL"
        OracleHelper.ExecuteNonQuery(sql,
            New OracleParameter("d", d),
            New OracleParameter("t", t),
            New OracleParameter("p", Decimal.Parse(txtNewPrice.Text)),
            New OracleParameter("h", ddlNewHoliday.SelectedValue),
            New OracleParameter("nr", ddlNewRelease.SelectedValue))
        txtNewShowDate.Text = "" : txtNewStartTime.Text = "" : txtNewPrice.Text = ""
        BindGrid()
        lblMessage.Text = "Show added."
    End Sub
End Class
End Namespace
