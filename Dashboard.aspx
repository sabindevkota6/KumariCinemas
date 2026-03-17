<%@ Page Title="Dashboard - KumariCinemas" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Sabin_DAWD.Dashboard" %>
<%@ Register Assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35" Namespace="System.Web.UI.DataVisualization.Charting" TagPrefix="asp" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
<!-- Page Styles -->
<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background-color: #FFFBEB;
        color: #333333;
    }
    .page-title {
        font-size: 22px;
        font-weight: bold;
        color: #A48374;
        margin-top: 15px;
        margin-bottom: 0;
    }
    .page-subtitle {
        color: #999999;
        font-size: 13px;
        margin-bottom: 5px;
    }
    .dashboard-image {
        width: 100%;
        max-height: 320px;
        object-fit: cover;
        border-radius: 8px;
        margin-top: 20px;
        border: 1px solid #e0d5c7;
    }
    .dashboard-card {
        background-color: #ffffff;
        color: #333333;
        padding: 25px;
        border-radius: 8px;
        margin-top: 20px;
        border: 1px solid #e0d5c7;
        min-height: 240px;
        text-align: center;
        margin-bottom: 20px;
    }
    .card-count {
        font-size: 40px;
        font-weight: bold;
        color: #A48374;
        margin-bottom: 10px;
    }
    .card-title {
        font-size: 22px;
        font-weight: bold;
        color: #A48374;
        margin-bottom: 10px;
    }
    .card-subtitle {
        color: #999999;
        font-size: 13px;
        margin-bottom: 22px;
    }
    .dashboard-link {
        display: inline-block;
        background-color: #A48374;
        color: #ffffff;
        text-decoration: none;
        padding: 6px 14px;
        border-radius: 4px;
        font-size: 13px;
    }
    .dashboard-link:hover {
        background-color: #8a6d5f;
        color: #ffffff;
        text-decoration: none;
    }
    .chart-container {
        background-color: #ffffff;
        color: #333333;
        padding: 20px;
        border-radius: 8px;
        margin-top: 20px;
        border: 1px solid #e0d5c7;
    }
    .chart-title {
        font-size: 18px;
        font-weight: bold;
        color: #A48374;
        margin-bottom: 4px;
        text-align: left;
    }
    .chart-subtitle {
        color: #999999;
        font-size: 13px;
        margin-bottom: 15px;
        text-align: left;
    }
    .chart-inner-title {
        display: block;
        font-size: 16px;
        font-weight: bold;
        color: #A48374;
        margin-bottom: 15px;
        text-align: center;
    }
    .cards-wrapper {
        max-width: 1100px;
        margin: 0 auto;
    }
    .cards-wrapper .col-md-4 {
        display: flex;
    }
    .cards-wrapper .col-md-4 > div {
        width: 100%;
    }
    .cards-wrapper .col-md-4 table {
      width: 100%;
    }
    /* to make chart image scale down on mobile screen for responsive design */
    #MainContent_Chart1 {
        max-width: 100% !important;
        height: auto !important;
    }
</style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Main Content -->
    <h2 class="page-title">Kumari Cinemas Dashboard</h2>
    <p class="page-subtitle">You can view a quick summary of the cinema system from this dashboard.</p>
    <hr style="border-top: 2px solid #A48374;" />
    
    <!-- Dashboard Image -->
    <img src="https://www.thefilmnepal.com/uploads/medias/kumari-nepali-movie.webp" alt="Kumari Cinemas Dashboard" class="dashboard-image" />

<!-- Dashboard Cards -->
<div class="cards-wrapper">
    <div class="row">
        <div class="col-md-4">
            <asp:FormView ID="FormViewUsers" runat="server" DataSourceID="SqlDataSourceUsersCount" Width="100%">
                <ItemTemplate>
                    <div class="dashboard-card">
                        <div class="card-count"><%# Eval("TOTALCOUNT") %></div>
                        <div class="card-title">Total Users</div>
                        <div class="card-subtitle">Registered Customers</div>
                        <a href="UserDetails.aspx" class="dashboard-link">View Details</a>
                    </div>
                </ItemTemplate>
            </asp:FormView>
        </div>
        <div class="col-md-4">
            <asp:FormView ID="FormViewMovies" runat="server" DataSourceID="SqlDataSourceMoviesCount" Width="100%">
                <ItemTemplate>
                    <div class="dashboard-card">
                        <div class="card-count"><%# Eval("TOTALCOUNT") %></div>
                        <div class="card-title">Movies</div>
                        <div class="card-subtitle">Movies in Database</div>
                        <a href="MovieDetails.aspx" class="dashboard-link">View Details</a>
                    </div>
                </ItemTemplate>
            </asp:FormView>
        </div>
        <div class="col-md-4">
            <asp:FormView ID="FormViewTheaters" runat="server" DataSourceID="SqlDataSourceTheatersCount" Width="100%">
                <ItemTemplate>
                    <div class="dashboard-card">
                        <div class="card-count"><%# Eval("TOTALCOUNT") %></div>
                        <div class="card-title">Theaters</div>
                        <div class="card-subtitle">Cinema Locations</div>
                        <a href="TheaterCityHallDetails.aspx" class="dashboard-link">View Details</a>
                    </div>
                </ItemTemplate>
            </asp:FormView>
        </div>
    </div>

    <div class="row">
        <div class="col-md-4">
            <asp:FormView ID="FormViewHalls" runat="server" DataSourceID="SqlDataSourceHallsCount" Width="100%">
                <ItemTemplate>
                    <div class="dashboard-card">
                        <div class="card-count"><%# Eval("TOTALCOUNT") %></div>
                        <div class="card-title">Halls</div>
                        <div class="card-subtitle">Total Screens</div>
                        <a href="TheaterCityHallDetails.aspx" class="dashboard-link">View Details</a>
                    </div>
                </ItemTemplate>
            </asp:FormView>
        </div>
        <div class="col-md-4">
            <asp:FormView ID="FormViewShows" runat="server" DataSourceID="SqlDataSourceShowsCount" Width="100%">
                <ItemTemplate>
                    <div class="dashboard-card">
                        <div class="card-count"><%# Eval("TOTALCOUNT") %></div>
                        <div class="card-title">Shows</div>
                        <div class="card-subtitle">Scheduled Showtimes</div>
                        <a href="ShowDetails.aspx" class="dashboard-link">View Details</a>
                    </div>
                </ItemTemplate>
            </asp:FormView>
        </div>
        <div class="col-md-4">
            <asp:FormView ID="FormViewTickets" runat="server" DataSourceID="SqlDataSourceTicketsCount" Width="100%">
                <ItemTemplate>
                    <div class="dashboard-card">
                        <div class="card-count"><%# Eval("TOTALCOUNT") %></div>
                        <div class="card-title">Tickets Sold</div>
                        <div class="card-subtitle">Total Bookings</div>
                        <a href="TicketDetails.aspx" class="dashboard-link">View Details</a>
                    </div>
                </ItemTemplate>
            </asp:FormView>
        </div>
    </div>
</div>

<asp:SqlDataSource ID="SqlDataSourceUsersCount" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT COUNT(*) AS TOTALCOUNT FROM &quot;User&quot;"></asp:SqlDataSource>
<asp:SqlDataSource ID="SqlDataSourceMoviesCount" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT COUNT(*) AS TOTALCOUNT FROM &quot;MOVIE&quot;"></asp:SqlDataSource>
<asp:SqlDataSource ID="SqlDataSourceTheatersCount" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT COUNT(*) AS TOTALCOUNT FROM &quot;THEATER&quot;"></asp:SqlDataSource>
<asp:SqlDataSource ID="SqlDataSourceHallsCount" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT COUNT(*) AS TOTALCOUNT FROM &quot;HALL&quot;"></asp:SqlDataSource>
<asp:SqlDataSource ID="SqlDataSourceShowsCount" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT COUNT(*) AS TOTALCOUNT FROM &quot;SHOW&quot;"></asp:SqlDataSource>
<asp:SqlDataSource ID="SqlDataSourceTicketsCount" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT COUNT(*) AS TOTALCOUNT FROM &quot;TICKET&quot;"></asp:SqlDataSource>

<!-- Data Visualization -->
<div class="chart-container">
    <h3 class="chart-title">Data Visualization</h3>
    <p class="chart-subtitle">Total Tickets Sold per Theater bar chart.</p>
    <div class="chart-inner-title">Ticket Sales Performance by Theater</div>
    <div class="text-center">
        <asp:Chart ID="Chart1" runat="server" DataSourceID="SqlDataSourceChart" Width="1050px" Height="500px" BackColor="White" Palette="None">
            <Series>
                <asp:Series Name="Series1" XValueMember="THEATERNAME" YValueMembers="TOTALTICKETS" ChartType="Column" Color="#A48374" IsValueShownAsLabel="true" LabelForeColor="#333333">
                </asp:Series>
            </Series>
            <ChartAreas>
                <asp:ChartArea Name="ChartArea1" BackColor="#FFFBEB">
                    <AxisX Title="Theater Name" Interval="1" TitleForeColor="#A48374" LabelStyle-ForeColor="#333333" LineColor="#A48374" MajorGrid-LineColor="#e0d5c7"></AxisX>
                    <AxisY Title="Tickets Sold" TitleForeColor="#A48374" LabelStyle-ForeColor="#333333" LineColor="#A48374" MajorGrid-LineColor="#e0d5c7"></AxisY>
                </asp:ChartArea>
            </ChartAreas>
        </asp:Chart>
    </div>
    <asp:SqlDataSource ID="SqlDataSourceChart" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT th.TheaterName AS THEATERNAME, COUNT(t.TicketID) AS TOTALTICKETS
        FROM Ticket t
        JOIN Show_Ticket st ON t.TicketID = st.TicketID
        JOIN Theater th ON st.TheaterID = th.TheaterID
        WHERE t.BookingStatus = 'Paid'
        GROUP BY th.TheaterName
        ORDER BY TOTALTICKETS DESC">
    </asp:SqlDataSource>
</div>
</asp:Content>
