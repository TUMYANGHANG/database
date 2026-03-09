<%@ Page Title="Theater / City Hall Details" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TheaterCityHallDetails.aspx.vb" Inherits="KumariCinemas.BasicForms.TheaterCityHallDetails" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Theater / City Hall Details</h2>
    <p><asp:Label ID="lblMessage" runat="server" ForeColor="Green" /></p>

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="HALL_ID"
        AllowPaging="True" PageSize="5" OnRowDeleting="GridView1_RowDeleting" OnRowUpdating="GridView1_RowUpdating" OnRowEditing="GridView1_RowEditing" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowDataBound="GridView1_RowDataBound"
        CssClass="table table-bordered">
        <Columns>
            <asp:BoundField DataField="HALL_ID" HeaderText="ID" ReadOnly="True" />
            <asp:TemplateField HeaderText="Cinema">
                <ItemTemplate><%# Eval("CINEMA_TITLE") %> (<%# Eval("CITY_NAME") %>)</ItemTemplate>
                <EditItemTemplate>
                    <asp:DropDownList ID="ddlCinema" runat="server" CssClass="form-control" DataTextField="CINEMA_TITLE" DataValueField="CINEMA_ID" />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Hall Name">
                <ItemTemplate><%# Eval("HALL_NAME") %></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="txtHallName" runat="server" Text='<%# Bind("HALL_NAME") %>' CssClass="form-control" /></EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Capacity">
                <ItemTemplate><%# Eval("SEAT_CAPACITY") %></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="txtCapacity" runat="server" Text='<%# Bind("SEAT_CAPACITY") %>' CssClass="form-control" /></EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Category">
                <ItemTemplate><%# Eval("HALL_CATEGORY") %></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="txtCategory" runat="server" Text='<%# Bind("HALL_CATEGORY") %>' CssClass="form-control" /></EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Base Price">
                <ItemTemplate><%# Eval("HALL_BASE_PRICE") %></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="txtBasePrice" runat="server" Text='<%# Bind("HALL_BASE_PRICE") %>' CssClass="form-control" /></EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Status">
                <ItemTemplate><%# Eval("HALL_STATUS") %></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="txtStatus" runat="server" Text='<%# Bind("HALL_STATUS") %>' CssClass="form-control" /></EditItemTemplate>
            </asp:TemplateField>
            <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
        </Columns>
    </asp:GridView>

    <h3>Add New Hall</h3>
    <div class="form-horizontal">
        <div class="form-group"><label>Cinema</label><asp:DropDownList ID="ddlNewCinema" runat="server" CssClass="form-control" DataTextField="CINEMA_TITLE" DataValueField="CINEMA_ID" /></div>
        <div class="form-group"><label>Hall Name</label><asp:TextBox ID="txtNewHallName" runat="server" CssClass="form-control" /></div>
        <div class="form-group"><label>Seat Capacity</label><asp:TextBox ID="txtNewCapacity" runat="server" CssClass="form-control" /></div>
        <div class="form-group"><label>Category</label><asp:TextBox ID="txtNewCategory" runat="server" CssClass="form-control" /></div>
        <div class="form-group"><label>Base Price</label><asp:TextBox ID="txtNewBasePrice" runat="server" CssClass="form-control" /></div>
        <div class="form-group"><label>Status</label><asp:TextBox ID="txtNewStatus" runat="server" CssClass="form-control" Text="Active" /></div>
        <asp:Button ID="btnInsert" runat="server" Text="Insert" OnClick="btnInsert_Click" CssClass="btn btn-primary" />
    </div>
</asp:Content>
