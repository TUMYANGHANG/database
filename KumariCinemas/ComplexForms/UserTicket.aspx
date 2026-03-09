<%@ Page Title="User Ticket Report" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UserTicket.aspx.vb" Inherits="KumariCinemas.ComplexForms.UserTicket" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <h2>User Ticket Report</h2>
    <p>For any user, view user details and tickets bought in the last 6 months.</p>

    <div class="form-group">
        <label>Select User</label>
        <asp:DropDownList ID="ddlUser" runat="server" CssClass="form-control" AutoPostBack="True" DataTextField="USER_FULL_NAME" DataValueField="USER_ID" OnSelectedIndexChanged="ddlUser_SelectedIndexChanged" />
    </div>

    <asp:Panel ID="pnlUserDetail" runat="server" Visible="False" CssClass="card mb-3">
        <div class="card-header">User Details</div>
        <div class="card-body">
            <asp:DetailsView ID="DetailsViewUser" runat="server" AutoGenerateRows="False" CssClass="table table-bordered">
                <Fields>
                    <asp:BoundField DataField="USER_ID" HeaderText="User ID" />
                    <asp:BoundField DataField="USER_FULL_NAME" HeaderText="Full Name" />
                    <asp:BoundField DataField="EMAIL_ADDRESS" HeaderText="Email" />
                    <asp:BoundField DataField="USER_ADDRESS" HeaderText="Address" />
                    <asp:BoundField DataField="CONTACT_NUMBER" HeaderText="Contact" />
                </Fields>
            </asp:DetailsView>
        </div>
    </asp:Panel>

    <h4>Tickets Bought (Last 6 Months)</h4>
    <asp:GridView ID="GridViewTickets" runat="server" AutoGenerateColumns="True" CssClass="table table-bordered" EmptyDataText="No tickets in the last 6 months." />
</asp:Content>
