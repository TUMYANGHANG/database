Imports System.Data
Imports Oracle.ManagedDataAccess.Client

Namespace BasicForms
Partial Public Class UserDetails
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then BindGrid()
    End Sub

    Private Sub BindGrid()
        Dim sql = "SELECT USER_ID, USER_FULL_NAME, EMAIL_ADDRESS, USER_ADDRESS, CONTACT_NUMBER FROM USERS ORDER BY USER_ID"
        GridView1.DataSource = OracleHelper.ExecuteQuery(sql)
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
        Dim id = GridView1.DataKeys(e.RowIndex).Value
        Dim row = GridView1.Rows(e.RowIndex)
        Dim fullName = CType(row.FindControl("txtFullName"), TextBox).Text
        Dim email = CType(row.FindControl("txtEmail"), TextBox).Text
        Dim addr = CType(row.FindControl("txtAddress"), TextBox).Text
        Dim contact = CType(row.FindControl("txtContact"), TextBox).Text
        Dim sql = "UPDATE USERS SET USER_FULL_NAME=:n, EMAIL_ADDRESS=:e, USER_ADDRESS=:a, CONTACT_NUMBER=:c WHERE USER_ID=:id"
        OracleHelper.ExecuteNonQuery(sql,
            New OracleParameter("n", fullName),
            New OracleParameter("e", email),
            New OracleParameter("a", If(String.IsNullOrEmpty(addr), DBNull.Value, CObj(addr))),
            New OracleParameter("c", If(String.IsNullOrEmpty(contact), DBNull.Value, CObj(contact))),
            New OracleParameter("id", id))
        GridView1.EditIndex = -1
        BindGrid()
        lblMessage.Text = "Updated."
    End Sub

    Protected Sub GridView1_RowDeleting(sender As Object, e As GridViewDeleteEventArgs)
        Dim id = GridView1.DataKeys(e.RowIndex).Value
        OracleHelper.ExecuteNonQuery("DELETE FROM USERS WHERE USER_ID=:id", New OracleParameter("id", id))
        BindGrid()
        lblMessage.Text = "Deleted."
    End Sub

    Protected Sub btnInsert_Click(sender As Object, e As EventArgs)
        Dim fullName = txtNewFullName.Text.Trim()
        Dim email = txtNewEmail.Text.Trim()
        Dim pwd = txtNewPassword.Text
        If String.IsNullOrEmpty(fullName) Or String.IsNullOrEmpty(pwd) Then
            lblMessage.Text = "Full name and password required."
            Return
        End If
        Dim sql = "INSERT INTO USERS (USER_ID, USER_FULL_NAME, EMAIL_ADDRESS, LOGIN_PASSWORD, USER_ADDRESS, CONTACT_NUMBER) " &
            "SELECT NVL(MAX(USER_ID),0)+1, :n, :e, :p, :a, :c FROM USERS"
        OracleHelper.ExecuteNonQuery(sql,
            New OracleParameter("n", fullName),
            New OracleParameter("e", If(String.IsNullOrEmpty(email), DBNull.Value, CObj(email))),
            New OracleParameter("p", pwd),
            New OracleParameter("a", If(String.IsNullOrEmpty(txtNewAddress.Text), DBNull.Value, CObj(txtNewAddress.Text))),
            New OracleParameter("c", If(String.IsNullOrEmpty(txtNewContact.Text), DBNull.Value, CObj(txtNewContact.Text))))
        txtNewFullName.Text = "" : txtNewEmail.Text = "" : txtNewPassword.Text = "" : txtNewAddress.Text = "" : txtNewContact.Text = ""
        BindGrid()
        lblMessage.Text = "User added."
    End Sub
End Class
End Namespace
