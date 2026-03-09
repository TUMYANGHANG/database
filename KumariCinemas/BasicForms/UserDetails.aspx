<%@ Page Title="User Details" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UserDetails.aspx.vb" Inherits="KumariCinemas.BasicForms.UserDetails" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <h2>User Details</h2>
    <p><asp:Label ID="lblMessage" runat="server" ForeColor="Green" /></p>

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="USER_ID"
        AllowPaging="True" PageSize="5" OnRowDeleting="GridView1_RowDeleting" OnRowUpdating="GridView1_RowUpdating" OnRowEditing="GridView1_RowEditing" OnRowCancelingEdit="GridView1_RowCancelingEdit"
        CssClass="table table-bordered">
        <Columns>
            <asp:BoundField DataField="USER_ID" HeaderText="ID" ReadOnly="True" />
            <asp:TemplateField HeaderText="Full Name">
                <ItemTemplate><%# Eval("USER_FULL_NAME") %></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="txtFullName" runat="server" Text='<%# Bind("USER_FULL_NAME") %>' CssClass="form-control" /></EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Email">
                <ItemTemplate><%# Eval("EMAIL_ADDRESS") %></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="txtEmail" runat="server" Text='<%# Bind("EMAIL_ADDRESS") %>' CssClass="form-control" /></EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Address">
                <ItemTemplate><%# Eval("USER_ADDRESS") %></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="txtAddress" runat="server" Text='<%# Bind("USER_ADDRESS") %>' CssClass="form-control" /></EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Contact">
                <ItemTemplate><%# Eval("CONTACT_NUMBER") %></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="txtContact" runat="server" Text='<%# Bind("CONTACT_NUMBER") %>' CssClass="form-control" /></EditItemTemplate>
            </asp:TemplateField>
            <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
        </Columns>
    </asp:GridView>

    <h3>Add New User</h3>
    <div class="form-horizontal">
        <div class="form-group"><label>Full Name</label><asp:TextBox ID="txtNewFullName" runat="server" CssClass="form-control" /></div>
        <div class="form-group"><label>Email</label><asp:TextBox ID="txtNewEmail" runat="server" CssClass="form-control" /></div>
        <div class="form-group"><label>Password</label><asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" CssClass="form-control" /></div>
        <div class="form-group"><label>Address</label><asp:TextBox ID="txtNewAddress" runat="server" CssClass="form-control" /></div>
        <div class="form-group"><label>Contact</label><asp:TextBox ID="txtNewContact" runat="server" CssClass="form-control" /></div>
        <asp:Button ID="btnInsert" runat="server" Text="Insert" OnClick="btnInsert_Click" CssClass="btn btn-primary" />
    </div>
</asp:Content>
