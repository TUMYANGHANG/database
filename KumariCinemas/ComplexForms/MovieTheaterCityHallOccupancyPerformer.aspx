<%@ Page Title="Top 3 Halls by Occupancy (per Movie)" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MovieTheaterCityHallOccupancyPerformer.aspx.vb" Inherits="KumariCinemas.ComplexForms.MovieTheaterCityHallOccupancyPerformer" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Movie – Top 3 Theater/City Hall by Seat Occupancy</h2>
    <p>For any movie, view the top 3 halls with maximum seat occupancy (%). Only paid tickets count.</p>

    <div class="form-group">
        <label>Select Movie</label>
        <asp:DropDownList ID="ddlMovie" runat="server" CssClass="form-control" AutoPostBack="True" DataTextField="MOVIE_TITLE" DataValueField="MOVIE_ID" OnSelectedIndexChanged="ddlMovie_SelectedIndexChanged" />
    </div>

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="True" CssClass="table table-bordered" EmptyDataText="No occupancy data for this movie." />
</asp:Content>
