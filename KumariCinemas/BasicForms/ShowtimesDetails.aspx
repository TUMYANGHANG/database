<%@ Page Title="Showtimes Details" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ShowtimesDetails.aspx.vb" Inherits="KumariCinemas.BasicForms.ShowtimesDetails" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Showtimes Details</h2>
    <p><asp:Label ID="lblMessage" runat="server" ForeColor="Green" /></p>

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="SHOW_ID"
        AllowPaging="True" PageSize="5" OnRowDeleting="GridView1_RowDeleting" OnRowUpdating="GridView1_RowUpdating" OnRowEditing="GridView1_RowEditing" OnRowCancelingEdit="GridView1_RowCancelingEdit"
        CssClass="table table-bordered">
        <Columns>
            <asp:BoundField DataField="SHOW_ID" HeaderText="ID" ReadOnly="True" />
            <asp:TemplateField HeaderText="Show Date">
                <ItemTemplate><%# Eval("SHOW_DATE", "{0:yyyy-MM-dd}") %></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="txtShowDate" runat="server" Text='<%# Bind("SHOW_DATE", "{0:yyyy-MM-dd}") %>' CssClass="form-control" TextMode="Date" /></EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Start Time">
                <ItemTemplate><%# Eval("SHOW_START_TIME") %></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="txtStartTime" runat="server" Text='<%# Bind("SHOW_START_TIME") %>' CssClass="form-control" /></EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Ticket Price">
                <ItemTemplate><%# Eval("SHOW_TICKET_PRICE") %></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="txtPrice" runat="server" Text='<%# Bind("SHOW_TICKET_PRICE") %>' CssClass="form-control" /></EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Holiday">
                <ItemTemplate><%# Eval("IS_HOLIDAY") %></ItemTemplate>
                <EditItemTemplate><asp:DropDownList ID="ddlHoliday" runat="server" CssClass="form-control"><asp:ListItem Value="N" Text="No" /><asp:ListItem Value="Y" Text="Yes" /></asp:DropDownList></EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="New Release">
                <ItemTemplate><%# Eval("IS_NEW_RELEASE") %></ItemTemplate>
                <EditItemTemplate><asp:DropDownList ID="ddlNewRelease" runat="server" CssClass="form-control"><asp:ListItem Value="N" Text="No" /><asp:ListItem Value="Y" Text="Yes" /></asp:DropDownList></EditItemTemplate>
            </asp:TemplateField>
            <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
        </Columns>
    </asp:GridView>

    <h3>Add New Show</h3>
    <div class="form-horizontal">
        <div class="form-group"><label>Show Date</label><asp:TextBox ID="txtNewShowDate" runat="server" CssClass="form-control" TextMode="Date" /></div>
        <div class="form-group"><label>Start Time</label><asp:TextBox ID="txtNewStartTime" runat="server" CssClass="form-control" placeholder="YYYY-MM-DD HH24:MI:SS" /></div>
        <div class="form-group"><label>Ticket Price</label><asp:TextBox ID="txtNewPrice" runat="server" CssClass="form-control" /></div>
        <div class="form-group"><label>Holiday</label><asp:DropDownList ID="ddlNewHoliday" runat="server" CssClass="form-control"><asp:ListItem Value="N" Text="No" /><asp:ListItem Value="Y" Text="Yes" /></asp:DropDownList></div>
        <div class="form-group"><label>New Release</label><asp:DropDownList ID="ddlNewRelease" runat="server" CssClass="form-control"><asp:ListItem Value="N" Text="No" /><asp:ListItem Value="Y" Text="Yes" /></asp:DropDownList></div>
        <asp:Button ID="btnInsert" runat="server" Text="Insert" OnClick="btnInsert_Click" CssClass="btn btn-primary" />
    </div>
</asp:Content>
