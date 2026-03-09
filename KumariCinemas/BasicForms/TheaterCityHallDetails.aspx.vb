Imports Oracle.ManagedDataAccess.Client

Namespace BasicForms
Partial Public Class TheaterCityHallDetails
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            BindCinemaDropdown()
            BindGrid()
        End If
    End Sub

    Private Sub BindCinemaDropdown()
        Dim dt = OracleHelper.ExecuteQuery("SELECT CINEMA_ID, CINEMA_TITLE FROM CINEMA ORDER BY CINEMA_TITLE")
        ddlNewCinema.DataSource = dt
        ddlNewCinema.DataBind()
    End Sub

    Private Sub BindGrid()
        Dim sql = "SELECT H.HALL_ID, H.HALL_NAME, H.SEAT_CAPACITY, H.HALL_CATEGORY, H.HALL_BASE_PRICE, H.HALL_STATUS, H.CINEMA_ID, C.CINEMA_TITLE, C.CITY_NAME FROM HALL H JOIN CINEMA C ON H.CINEMA_ID = C.CINEMA_ID ORDER BY H.HALL_ID"
        GridView1.DataSource = OracleHelper.ExecuteQuery(sql)
        GridView1.DataBind()
    End Sub

    Protected Sub GridView1_RowDataBound(sender As Object, e As GridViewRowEventArgs)
        If e.Row.RowType = DataControlRowType.DataRow AndAlso (e.Row.RowState And DataControlRowState.Edit) = DataControlRowState.Edit Then
            Dim ddl = CType(e.Row.FindControl("ddlCinema"), DropDownList)
            If ddl IsNot Nothing Then
                ddl.DataSource = OracleHelper.ExecuteQuery("SELECT CINEMA_ID, CINEMA_TITLE FROM CINEMA ORDER BY CINEMA_TITLE")
                ddl.DataBind()
                Dim dr = CType(e.Row.DataItem, Data.DataRowView)
                If dr IsNot Nothing Then ddl.SelectedValue = dr("CINEMA_ID").ToString()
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
        Dim cinemaId = CType(row.FindControl("ddlCinema"), DropDownList).SelectedValue
        Dim hallName = CType(row.FindControl("txtHallName"), TextBox).Text
        Dim cap = CType(row.FindControl("txtCapacity"), TextBox).Text
        Dim cat = CType(row.FindControl("txtCategory"), TextBox).Text
        Dim price = CType(row.FindControl("txtBasePrice"), TextBox).Text
        Dim st = CType(row.FindControl("txtStatus"), TextBox).Text
        OracleHelper.ExecuteNonQuery("UPDATE HALL SET CINEMA_ID=:c, HALL_NAME=:n, SEAT_CAPACITY=:cap, HALL_CATEGORY=:cat, HALL_BASE_PRICE=:p, HALL_STATUS=:s WHERE HALL_ID=:id",
            New OracleParameter("c", Integer.Parse(cinemaId)),
            New OracleParameter("n", hallName),
            New OracleParameter("cap", Integer.Parse(cap)),
            New OracleParameter("cat", If(String.IsNullOrEmpty(cat), DBNull.Value, CObj(cat))),
            New OracleParameter("p", If(String.IsNullOrEmpty(price), DBNull.Value, CObj(Decimal.Parse(price)))),
            New OracleParameter("s", If(String.IsNullOrEmpty(st), DBNull.Value, CObj(st))),
            New OracleParameter("id", id))
        GridView1.EditIndex = -1
        BindGrid()
        lblMessage.Text = "Updated."
    End Sub

    Protected Sub GridView1_RowDeleting(sender As Object, e As GridViewDeleteEventArgs)
        Dim id = GridView1.DataKeys(e.RowIndex).Value
        OracleHelper.ExecuteNonQuery("DELETE FROM HALL WHERE HALL_ID=:id", New OracleParameter("id", id))
        BindGrid()
        lblMessage.Text = "Deleted."
    End Sub

    Protected Sub btnInsert_Click(sender As Object, e As EventArgs)
        Dim cinemaId = ddlNewCinema.SelectedValue
        Dim hallName = txtNewHallName.Text.Trim()
        Dim capStr = txtNewCapacity.Text.Trim()
        If String.IsNullOrEmpty(hallName) Or String.IsNullOrEmpty(capStr) Then
            lblMessage.Text = "Hall name and capacity required."
            Return
        End If
        Dim sql = "INSERT INTO HALL (HALL_ID, HALL_NAME, SEAT_CAPACITY, HALL_CATEGORY, HALL_BASE_PRICE, HALL_STATUS, CINEMA_ID) " &
            "SELECT NVL(MAX(HALL_ID),0)+1, :n, :cap, :cat, :p, :s, :c FROM HALL"
        OracleHelper.ExecuteNonQuery(sql,
            New OracleParameter("n", hallName),
            New OracleParameter("cap", Integer.Parse(capStr)),
            New OracleParameter("cat", If(String.IsNullOrEmpty(txtNewCategory.Text), DBNull.Value, CObj(txtNewCategory.Text))),
            New OracleParameter("p", If(String.IsNullOrEmpty(txtNewBasePrice.Text), DBNull.Value, CObj(Decimal.Parse(txtNewBasePrice.Text)))),
            New OracleParameter("s", If(String.IsNullOrEmpty(txtNewStatus.Text), "Active", txtNewStatus.Text)),
            New OracleParameter("c", Integer.Parse(cinemaId)))
        txtNewHallName.Text = "" : txtNewCapacity.Text = "" : txtNewCategory.Text = "" : txtNewBasePrice.Text = "" : txtNewStatus.Text = "Active"
        BindGrid()
        lblMessage.Text = "Hall added."
    End Sub
End Class
End Namespace
