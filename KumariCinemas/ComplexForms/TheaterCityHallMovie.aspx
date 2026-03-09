<%@ Page Title="Theater / City Hall Movie & Showtime" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TheaterCityHallMovie.aspx.vb" Inherits="KumariCinemas.ComplexForms.TheaterCityHallMovie" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Theater / City Hall – Movie & Showtime</h2>
    <p>For any theater/city hall, view movie and showtime details.</p>

    <div class="form-group">
        <label>Select Hall</label>
        <asp:DropDownList ID="ddlHall" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlHall_SelectedIndexChanged" />
    </div>

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="True" CssClass="table table-bordered" EmptyDataText="No shows for this hall." />
</asp:Content>
