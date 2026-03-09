<%@ Page Title="Ticket Details" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TicketDetails.aspx.vb" Inherits="KumariCinemas.BasicForms.TicketDetails" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Ticket Details</h2>
    <p><asp:Label ID="lblMessage" runat="server" ForeColor="Green" /></p>

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="TICKET_ID"
        AllowPaging="True" PageSize="5" OnRowDeleting="GridView1_RowDeleting" OnRowUpdating="GridView1_RowUpdating" OnRowEditing="GridView1_RowEditing" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowDataBound="GridView1_RowDataBound"
        CssClass="table table-bordered">
        <Columns>
            <asp:BoundField DataField="TICKET_ID" HeaderText="ID" ReadOnly="True" />
            <asp:TemplateField HeaderText="Booking">
                <ItemTemplate><%# Eval("BOOKING_ID") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:DropDownList ID="ddlBooking" runat="server" CssClass="form-control" DataTextField="BOOKING_ID" DataValueField="BOOKING_ID" />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Issued Time">
                <ItemTemplate><%# Eval("TICKET_ISSUED_TIME") %></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="txtIssuedTime" runat="server" Text='<%# Bind("TICKET_ISSUED_TIME") %>' CssClass="form-control" /></EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Status">
                <ItemTemplate><%# Eval("TICKET_STATUS") %></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="txtStatus" runat="server" Text='<%# Bind("TICKET_STATUS") %>' CssClass="form-control" /></EditItemTemplate>
            </asp:TemplateField>
            <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
        </Columns>
    </asp:GridView>

    <h3>Add New Ticket</h3>
    <div class="form-horizontal">
        <div class="form-group"><label>Booking</label><asp:DropDownList ID="ddlNewBooking" runat="server" CssClass="form-control" DataTextField="BOOKING_ID" DataValueField="BOOKING_ID" /></div>
        <div class="form-group"><label>Status</label><asp:TextBox ID="txtNewStatus" runat="server" CssClass="form-control" Text="Issued" /></div>
        <asp:Button ID="btnInsert" runat="server" Text="Insert" OnClick="btnInsert_Click" CssClass="btn btn-primary" />
    </div>
</asp:Content>
