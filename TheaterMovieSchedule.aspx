<%@ Page Title="Theater Movie Schedule - KumariCinemas" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TheaterMovieSchedule.aspx.cs" Inherits="Sabin_DAWD.TheaterMovieSchedule" %>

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
            margin-bottom: 12px;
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
    <h2 class="page-title">Theater Movie Schedule</h2>
    <p class="page-subtitle">You can view the movie schedule for the selected theater and hall from this page.</p>
    <hr style="border-top: 2px solid #A48374;" />

    <!-- Filter Section -->
    <div class="filter-container">
        <div class="row">
            <div class="col-md-6">
                <label class="filter-label">Select Theater:</label>
                <asp:DropDownList ID="ddlTheaters" runat="server" AutoPostBack="True" DataSourceID="SqlDataSourceTheaters" DataTextField="THEATERNAME" DataValueField="THEATERID" CssClass="filter-select"></asp:DropDownList>
            </div>
            <div class="col-md-6">
                <label class="filter-label">Select Hall:</label>
                <asp:DropDownList ID="ddlHalls" runat="server" AutoPostBack="True" DataSourceID="SqlDataSourceHalls" DataTextField="HALLNAME" DataValueField="HALLID" CssClass="filter-select"></asp:DropDownList>
            </div>
        </div>
        <asp:SqlDataSource ID="SqlDataSourceHalls" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT DISTINCT h.HallID, h.HallName 
            FROM Hall h
            JOIN Theater_Hall th ON h.HallID = th.HallID
            WHERE th.TheaterID = :SelectedTheaterID
            ORDER BY h.HallName">
            <SelectParameters>
                <asp:ControlParameter ControlID="ddlTheaters" Name="SelectedTheaterID" PropertyName="SelectedValue" />
            </SelectParameters>
        </asp:SqlDataSource>
        <asp:SqlDataSource ID="SqlDataSourceTheaters" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT * FROM &quot;THEATER&quot; ORDER BY &quot;THEATERID&quot;"></asp:SqlDataSource>
    </div>

    <!-- Schedule Table -->
    <div class="table-container">
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSourceSchedule" CssClass="table table-bordered" UseAccessibleHeader="True">
            <HeaderStyle BackColor="#A48374" ForeColor="White" Font-Bold="True" />
            <Columns>
                <asp:BoundField DataField="MOVIETITLE" HeaderText="MOVIETITLE" SortExpression="MOVIETITLE" />
                <asp:BoundField DataField="GENRE" HeaderText="GENRE" SortExpression="GENRE" />
                <asp:BoundField DataField="DURATION" HeaderText="DURATION" SortExpression="DURATION" />
                <asp:BoundField DataField="SHOWDATE" HeaderText="SHOWDATE" SortExpression="SHOWDATE" DataFormatString="{0:MM/dd/yyyy}" />
                <asp:BoundField DataField="SHOWTIME" HeaderText="SHOWTIME" SortExpression="SHOWTIME" DataFormatString="{0:hh:mm:ss tt}" />
                <asp:BoundField DataField="BASEPRICE" HeaderText="BASEPRICE" SortExpression="BASEPRICE" />
            </Columns>
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSourceSchedule" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT DISTINCT
            m.MovieTitle,
            m.Genre,
            m.Duration,
            s.ShowDate,
            s.ShowTime,
            s.BasePrice
        FROM Show s
        JOIN Hall_Show hs ON s.ShowID = hs.ShowID
        JOIN Movie m ON hs.MovieID = m.MovieID
        WHERE hs.HallID = :SelectedHallID
        ORDER BY s.ShowDate, s.ShowTime">
            <SelectParameters>
                <asp:ControlParameter ControlID="ddlHalls" Name="SelectedHallID" PropertyName="SelectedValue" />
            </SelectParameters>
        </asp:SqlDataSource>
    </div>
</asp:Content>
