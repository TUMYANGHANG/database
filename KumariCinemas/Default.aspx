<%@ Page Title="Home" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.vb" Inherits="KumariCinemas._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <section class="row mb-4" aria-labelledby="title">
            <h1 id="title" class="display-4">KumariCinemas</h1>
            <p class="lead">Cinema chain – ticket management and showtimes</p>
        </section>

        <div class="row mb-4">
            <div class="col-md-12">
                <h2 class="h4">Dashboard</h2>
                <div class="row">
                    <div class="col-md-3 col-6 mb-3">
                        <div class="card bg-primary text-white">
                            <div class="card-body">
                                <h5 class="card-title">Users</h5>
                                <p class="card-text small">Manage user details</p>
                                <a href="BasicForms/UserDetails.aspx" class="btn btn-light btn-sm">Open</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3 col-6 mb-3">
                        <div class="card bg-secondary text-white">
                            <div class="card-body">
                                <h5 class="card-title">Halls</h5>
                                <p class="card-text small">Theater / city hall details</p>
                                <a href="BasicForms/TheaterCityHallDetails.aspx" class="btn btn-light btn-sm">Open</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3 col-6 mb-3">
                        <div class="card bg-success text-white">
                            <div class="card-body">
                                <h5 class="card-title">Showtimes</h5>
                                <p class="card-text small">Show dates and times</p>
                                <a href="BasicForms/ShowtimesDetails.aspx" class="btn btn-light btn-sm">Open</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3 col-6 mb-3">
                        <div class="card bg-info text-white">
                            <div class="card-body">
                                <h5 class="card-title">Movies</h5>
                                <p class="card-text small">Movie details</p>
                                <a href="BasicForms/MovieDetails.aspx" class="btn btn-light btn-sm">Open</a>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-3 col-6 mb-3">
                        <div class="card bg-warning text-dark">
                            <div class="card-body">
                                <h5 class="card-title">Tickets</h5>
                                <p class="card-text small">Ticket details</p>
                                <a href="BasicForms/TicketDetails.aspx" class="btn btn-dark btn-sm">Open</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3 col-6 mb-3">
                        <div class="card border-primary">
                            <div class="card-body">
                                <h5 class="card-title">User Ticket Report</h5>
                                <p class="card-text small">User + tickets (6 months)</p>
                                <a href="ComplexForms/UserTicket.aspx" class="btn btn-primary btn-sm">Open</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3 col-6 mb-3">
                        <div class="card border-success">
                            <div class="card-body">
                                <h5 class="card-title">Hall → Movie & Showtime</h5>
                                <p class="card-text small">By hall</p>
                                <a href="ComplexForms/TheaterCityHallMovie.aspx" class="btn btn-success btn-sm">Open</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3 col-6 mb-3">
                        <div class="card border-info">
                            <div class="card-body">
                                <h5 class="card-title">Top 3 Occupancy</h5>
                                <p class="card-text small">By movie (paid only)</p>
                                <a href="ComplexForms/MovieTheaterCityHallOccupancyPerformer.aspx" class="btn btn-info btn-sm">Open</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <section class="row">
            <div class="col-md-12">
                <h2 class="h5">Options menu</h2>
                <ul class="list-group list-group-horizontal-md flex-wrap">
                    <li class="list-group-item"><a href="BasicForms/UserDetails.aspx">User Details</a></li>
                    <li class="list-group-item"><a href="BasicForms/TheaterCityHallDetails.aspx">Theater/City Hall Details</a></li>
                    <li class="list-group-item"><a href="BasicForms/ShowtimesDetails.aspx">Showtimes Details</a></li>
                    <li class="list-group-item"><a href="BasicForms/MovieDetails.aspx">Movie Details</a></li>
                    <li class="list-group-item"><a href="BasicForms/TicketDetails.aspx">Ticket Details</a></li>
                    <li class="list-group-item"><a href="ComplexForms/UserTicket.aspx">User Ticket (6 months)</a></li>
                    <li class="list-group-item"><a href="ComplexForms/TheaterCityHallMovie.aspx">TheaterCityHall Movie</a></li>
                    <li class="list-group-item"><a href="ComplexForms/MovieTheaterCityHallOccupancyPerformer.aspx">Top 3 Occupancy</a></li>
                </ul>
            </div>
        </section>
    </main>

</asp:Content>
