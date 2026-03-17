<%@ Page Title="User Ticket History - KumariCinemas" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UserTicketHistory.aspx.cs" Inherits="Sabin_DAWD.UserTicketHistory" %>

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
    <h2 class="page-title">User Ticket History</h2>
    <p class="page-subtitle">You can view the recent ticket history for the selected user from this page.</p>
    <hr style="border-top: 2px solid #A48374;" />

    <!-- Filter Section -->
    <div class="filter-container">
        <label class="filter-label">Select User:</label>
        <asp:DropDownList ID="ddlUsers" runat="server" AutoPostBack="True" DataSourceID="SqlDataSourceUsers" DataTextField="FULL_INFO" DataValueField="USERID" CssClass="filter-select" OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged1"></asp:DropDownList>
        <asp:SqlDataSource ID="SqlDataSourceUsers" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT UserID, Username || ' (' || UserEmail || ')' AS FULL_INFO FROM &quot;User&quot; ORDER BY Username"></asp:SqlDataSource>
    </div>

    <!-- Ticket History Table -->
    <div class="table-container">
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="TICKETID" DataSourceID="SqlDataSourceTickets" CssClass="table table-bordered" UseAccessibleHeader="True">
            <HeaderStyle BackColor="#A48374" ForeColor="White" Font-Bold="True" />
            <Columns>
                <asp:BoundField DataField="USERNAME" HeaderText="USERNAME" SortExpression="USERNAME" />
                <asp:BoundField DataField="USEREMAIL" HeaderText="USEREMAIL" SortExpression="USEREMAIL" />
                <asp:BoundField DataField="TICKETID" HeaderText="TICKETID" ReadOnly="True" SortExpression="TICKETID" />
                <asp:BoundField DataField="MOVIETITLE" HeaderText="MOVIETITLE" SortExpression="MOVIETITLE" />
                <asp:BoundField DataField="THEATERNAME" HeaderText="THEATERNAME" SortExpression="THEATERNAME" />
                <asp:BoundField DataField="HALLNAME" HeaderText="HALLNAME" SortExpression="HALLNAME" />
                <asp:BoundField DataField="BOOKINGDATE" HeaderText="BOOKINGDATE" SortExpression="BOOKINGDATE" DataFormatString="{0:MM/dd/yyyy}" />
                <asp:BoundField DataField="TICKETPRICE" HeaderText="TICKETPRICE" SortExpression="TICKETPRICE" />
                <asp:BoundField DataField="BOOKINGSTATUS" HeaderText="BOOKINGSTATUS" SortExpression="BOOKINGSTATUS" />
            </Columns>
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSourceTickets" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT 
            u.Username,
            u.UserEmail,
            t.TicketID,
            m.MovieTitle,
            th.TheaterName,
            h.HallName,
            t.BookingDate,
            t.TicketPrice,
            t.BookingStatus
        FROM &quot;User&quot; u
        JOIN Show_Ticket st ON u.UserID = st.UserID
        JOIN Ticket t ON st.TicketID = t.TicketID
        JOIN Movie m ON st.MovieID = m.MovieID
        JOIN Theater th ON st.TheaterID = th.TheaterID
        JOIN Hall h ON st.HallID = h.HallID
        WHERE u.UserID = :SelectedUserID 
        AND t.BookingDate &gt;= ADD_MONTHS(SYSDATE, -6)
        ORDER BY t.BookingDate DESC">
            <SelectParameters>
                <asp:ControlParameter ControlID="ddlUsers" Name="SelectedUserID" PropertyName="SelectedValue" />
            </SelectParameters>
        </asp:SqlDataSource>
    </div>
</asp:Content>
