<%@ Page Title="Movie Details" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MovieDetails.aspx.vb" Inherits="KumariCinemas.BasicForms.MovieDetails" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Movie Details</h2>
    <p><asp:Label ID="lblMessage" runat="server" ForeColor="Green" /></p>

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="MOVIE_ID"
        AllowPaging="True" PageSize="5" OnRowDeleting="GridView1_RowDeleting" OnRowUpdating="GridView1_RowUpdating" OnRowEditing="GridView1_RowEditing" OnRowCancelingEdit="GridView1_RowCancelingEdit"
        CssClass="table table-bordered">
        <Columns>
            <asp:BoundField DataField="MOVIE_ID" HeaderText="ID" ReadOnly="True" />
            <asp:TemplateField HeaderText="Title">
                <ItemTemplate><%# Eval("MOVIE_TITLE") %></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="txtTitle" runat="server" Text='<%# Bind("MOVIE_TITLE") %>' CssClass="form-control" /></EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Duration">
                <ItemTemplate><%# Eval("MOVIE_DURATION") %></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="txtDuration" runat="server" Text='<%# Bind("MOVIE_DURATION") %>' CssClass="form-control" /></EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Language">
                <ItemTemplate><%# Eval("AUDIO_LANGUAGE") %></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="txtLang" runat="server" Text='<%# Bind("AUDIO_LANGUAGE") %>' CssClass="form-control" /></EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Genre">
                <ItemTemplate><%# Eval("MOVIE_GENRE") %></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="txtGenre" runat="server" Text='<%# Bind("MOVIE_GENRE") %>' CssClass="form-control" /></EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Release Date">
                <ItemTemplate><%# Eval("RELEASE_DATE", "{0:yyyy-MM-dd}") %></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="txtReleaseDate" runat="server" Text='<%# Bind("RELEASE_DATE", "{0:yyyy-MM-dd}") %>' CssClass="form-control" TextMode="Date" /></EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Status">
                <ItemTemplate><%# Eval("MOVIE_STATUS") %></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="txtStatus" runat="server" Text='<%# Bind("MOVIE_STATUS") %>' CssClass="form-control" /></EditItemTemplate>
            </asp:TemplateField>
            <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
        </Columns>
    </asp:GridView>

    <h3>Add New Movie</h3>
    <div class="form-horizontal">
        <div class="form-group"><label>Title</label><asp:TextBox ID="txtNewTitle" runat="server" CssClass="form-control" /></div>
        <div class="form-group"><label>Duration (min)</label><asp:TextBox ID="txtNewDuration" runat="server" CssClass="form-control" /></div>
        <div class="form-group"><label>Language</label><asp:TextBox ID="txtNewLang" runat="server" CssClass="form-control" /></div>
        <div class="form-group"><label>Genre</label><asp:TextBox ID="txtNewGenre" runat="server" CssClass="form-control" /></div>
        <div class="form-group"><label>Release Date</label><asp:TextBox ID="txtNewReleaseDate" runat="server" CssClass="form-control" TextMode="Date" /></div>
        <div class="form-group"><label>Status</label><asp:TextBox ID="txtNewStatus" runat="server" CssClass="form-control" Text="Now Showing" /></div>
        <asp:Button ID="btnInsert" runat="server" Text="Insert" OnClick="btnInsert_Click" CssClass="btn btn-primary" />
    </div>
</asp:Content>
