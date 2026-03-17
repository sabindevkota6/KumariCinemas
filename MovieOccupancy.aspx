<%@ Page Title="Movie Occupancy - KumariCinemas" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MovieOccupancy.aspx.cs" Inherits="Sabin_DAWD.MovieOccupancy" %>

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
        .filter-container {
            background-color: #ffffff;
            color: #333333;
            padding: 20px;
            border-radius: 8px;
            margin-top: 20px;
            border: 1px solid #e0d5c7;
            font-size: 13px;
        }
        .filter-label {
            display: block;
            font-weight: bold;
            color: #A48374;
            margin-bottom: 8px;
        }
        .filter-select {
            width: 100%;
            max-width: 350px;
            padding: 6px 12px;
            border: 1px solid #d5c8b8;
            border-radius: 4px;
            font-size: 13px;
            background-color: #ffffff;
            color: #333333;
        }
        .table-container {
            background-color: #ffffff;
            color: #333333;
            padding: 20px;
            border-radius: 8px;
            margin-top: 20px;
            border: 1px solid #e0d5c7;
            font-size: 13px;
            overflow-x: auto;
        }
        .table {
            background-color: #ffffff;
            color: #333333;
            font-size: 13px;
        }
        .table thead {
            background-color: #A48374;
            color: #ffffff;
        }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Main Content -->
    <h2 class="page-title">Movie Occupancy</h2>
    <p class="page-subtitle">You can view the top occupancy details for the selected movie from this page.</p>
    <hr style="border-top: 2px solid #A48374;" />

    <!-- Filter Section -->
    <div class="filter-container">
        <label class="filter-label">Select Movie:</label>
        <asp:DropDownList ID="ddlMovies" runat="server" AutoPostBack="True" DataSourceID="SqlDataSourceMovies" DataTextField="MOVIETITLE" DataValueField="MOVIEID" CssClass="filter-select" OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged">
        </asp:DropDownList>
        <asp:SqlDataSource ID="SqlDataSourceMovies" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT MovieID, MovieTitle FROM Movie ORDER BY MovieID"></asp:SqlDataSource>
    </div>

    <!-- Occupancy Table -->
    <div class="table-container">
        <asp:GridView ID="GridView1" runat="server" DataSourceID="SqlDataSourceOccupancy" CssClass="table table-bordered" UseAccessibleHeader="True">
            <HeaderStyle BackColor="#A48374" ForeColor="White" Font-Bold="True" />
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSourceOccupancy" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT TheaterName, HallName, SeatCapacity, TicketsSold, OccupancyPercentage
FROM (
    SELECT 
        th.TheaterName,
        h.HallName,
        h.HallCapacity AS SeatCapacity,
        COUNT(t.TicketID) AS TicketsSold,
        ROUND((COUNT(t.TicketID) / h.HallCapacity) * 100, 2) AS OccupancyPercentage
    FROM Show_Ticket st
    JOIN Ticket t ON st.TicketID = t.TicketID
    JOIN Theater th ON st.TheaterID = th.TheaterID
    JOIN Hall h ON st.HallID = h.HallID
    WHERE st.MovieID = :SelectedMovieID
      AND t.BookingStatus = 'Paid'
    GROUP BY 
        th.TheaterName, 
        h.HallName, 
        h.HallCapacity
    ORDER BY OccupancyPercentage DESC
)
WHERE ROWNUM &lt;= 3">
            <SelectParameters>
                <asp:ControlParameter ControlID="ddlMovies" Name="SelectedMovieID" PropertyName="SelectedValue" />
            </SelectParameters>
        </asp:SqlDataSource>
    </div>
</asp:Content>
