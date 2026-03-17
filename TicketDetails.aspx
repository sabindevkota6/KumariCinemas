<%@ Page Title="Ticket Details - KumariCinemas" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TicketDetails.aspx.cs" Inherits="Sabin_DAWD.TicketDetails" %>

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
        .table {
            background-color: #ffffff;
            color: #333333;
            font-size: 13px;
        }
        .table thead {
            background-color: #A48374;
            color: #ffffff;
        }
        .table a {
            color: #A48374;
            font-weight: bold;
        }
        .form-container {
            background-color: #ffffff;
            color: #333333;
            padding: 20px;
            border-radius: 8px;
            margin-top: 20px;
            max-width: 100%;
            border: 1px solid #e0d5c7;
            font-size: 13px;
        }
        .form-container label {
            display: block;
            font-weight: bold;
            color: #A48374;
            margin-bottom: 8px;
        }
        .form-container .row {
            margin-bottom: 10px;
        }
        /* 5 fields per row approach for insert form on desktop */
        @media (min-width: 992px) {
            .form-container .row.five-cols {
                display: grid;
                grid-template-columns: repeat(5, minmax(190px, 1fr));
                column-gap: 14px;
                row-gap: 10px;
            }
            .form-container {
                max-width: 1320px;
                margin-left: auto;
                margin-right: auto;
            }
        }
        .form-container input[type="text"],
        .form-container .form-control {
            padding: 6px 12px;
            border: 1px solid #d5c8b8;
            border-radius: 4px;
            font-size: 13px;
            margin-bottom: 12px;
        }
        .button-row {
            text-align: center;
            margin-top: 20px;
        }
        .btn-brown {
            background-color: #A48374;
            color: #ffffff;
            border: none;
        }
        .btn-brown:hover {
            background-color: #8a6d5f;
            color: #ffffff;
        }
        .btn-grey {
            background-color: #888888;
            color: #ffffff;
            border: none;
        }
        .btn-grey:hover {
            background-color: #777777;
            color: #ffffff;
        }
        .table input[type="text"] {
            width: 90px;
            padding: 4px 6px;
            font-size: 12px;
        }
        .table input[type="date"] {
            width: 140px;
            padding: 4px 6px;
            font-size: 12px;
            display: inline-block;
        }
        .table input[type="time"] {
            width: 120px;
            padding: 4px 6px;
            font-size: 12px;
            display: inline-block;
        }
        .table select.form-control {
            width: 120px;
            padding: 4px 6px;
            font-size: 12px;
            display: inline-block;
        }
        .error-banner {
            background-color: #d9534f;
            color: #ffffff;
            padding: 12px;
            border-radius: 5px;
            margin-top: 15px;
            font-size: 13px;
            font-weight: normal;
        }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Main Content -->
    <h2 class="page-title">Ticket Details</h2>
    <p class="page-subtitle">You can view, edit and add ticket details from this page.</p>
    <hr style="border-top: 2px solid #A48374;" />

    <!-- Ticket Details Table -->
    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AutoGenerateColumns="False" DataKeyNames="TICKETID" DataSourceID="SqlDataSource1" CssClass="table table-bordered" UseAccessibleHeader="True" OnRowDataBound="GridView1_RowDataBound" OnRowDeleted="GridView1_RowDeleted">
        <HeaderStyle BackColor="#A48374" ForeColor="White" Font-Bold="True" />
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ValidationGroup="TicketUpdateGroup" />
            <asp:BoundField DataField="TICKETID" HeaderText="TICKETID" ReadOnly="True" SortExpression="TICKETID" />
            <asp:TemplateField HeaderText="BOOKINGDATE" SortExpression="BOOKINGDATE">
                <ItemTemplate><%# Eval("BOOKINGDATE", "{0:MM/dd/yyyy}") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="BOOKINGDATETextBox" runat="server" Text='<%# Bind("BOOKINGDATE", "{0:yyyy-MM-dd}") %>' CssClass="form-control" TextMode="Date" />
                    <asp:RequiredFieldValidator ID="ReqValidatorBookingDateEdit" runat="server" ControlToValidate="BOOKINGDATETextBox" ErrorMessage="* Booking Date is required" ForeColor="Red" ValidationGroup="TicketUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="BOOKINGTIME" SortExpression="BOOKINGTIME">
                <ItemTemplate><%# Eval("BOOKINGTIME", "{0:hh:mm:ss tt}") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="BOOKINGTIMETextBox" runat="server" Text='<%# Bind("BOOKINGTIME", "{0:HH:mm:ss}") %>' CssClass="form-control" TextMode="Time" step="1" />
                    <asp:RequiredFieldValidator ID="ReqValidatorBookingTimeEdit" runat="server" ControlToValidate="BOOKINGTIMETextBox" ErrorMessage="* Booking Time is required" ForeColor="Red" ValidationGroup="TicketUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="BOOKINGSTATUS" SortExpression="BOOKINGSTATUS">
                <ItemTemplate><%# Eval("BOOKINGSTATUS") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:DropDownList ID="BOOKINGSTATUSDropDown" runat="server" SelectedValue='<%# Bind("BOOKINGSTATUS") %>' CssClass="form-control">
                        <asp:ListItem Text="-- Select --" Value="" />
                        <asp:ListItem Text="Paid" Value="Paid" />
                        <asp:ListItem Text="Booked" Value="Booked" />
                        <asp:ListItem Text="Cancelled" Value="Cancelled" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="ReqValidatorBookingStatusEdit" runat="server" ControlToValidate="BOOKINGSTATUSDropDown" ErrorMessage="* Booking Status is required" ForeColor="Red" ValidationGroup="TicketUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="PAYMENTSTATUS" SortExpression="PAYMENTSTATUS">
                <ItemTemplate><%# Eval("PAYMENTSTATUS") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:DropDownList ID="PAYMENTSTATUSDropDown" runat="server" SelectedValue='<%# Bind("PAYMENTSTATUS") %>' CssClass="form-control">
                        <asp:ListItem Text="-- Select --" Value="" />
                        <asp:ListItem Text="Paid" Value="Paid" />
                        <asp:ListItem Text="Unpaid" Value="Unpaid" />
                        <asp:ListItem Text="Refunded" Value="Refunded" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="ReqValidatorPaymentStatusEdit" runat="server" ControlToValidate="PAYMENTSTATUSDropDown" ErrorMessage="* Payment Status is required" ForeColor="Red" ValidationGroup="TicketUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="SEATNO" SortExpression="SEATNO">
                <ItemTemplate><%# Eval("SEATNO") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="SEATNOTextBox" runat="server" Text='<%# Bind("SEATNO") %>' CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="ReqValidatorSeatNoEdit" runat="server" ControlToValidate="SEATNOTextBox" ErrorMessage="* Seat No is required" ForeColor="Red" ValidationGroup="TicketUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="TICKETPRICE" SortExpression="TICKETPRICE">
                <ItemTemplate><%# Eval("TICKETPRICE") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="TICKETPRICETextBox" runat="server" Text='<%# Bind("TICKETPRICE") %>' CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="ReqValidatorTicketPriceEdit" runat="server" ControlToValidate="TICKETPRICETextBox" ErrorMessage="* Ticket Price is required" ForeColor="Red" ValidationGroup="TicketUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="CompValidatorTicketPriceEdit" runat="server" ControlToValidate="TICKETPRICETextBox" Operator="DataTypeCheck" Type="Currency" ErrorMessage="* Ticket Price must be a number" ForeColor="Red" ValidationGroup="TicketUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:CompareValidator>
                    <asp:RangeValidator ID="RangeValidatorTicketPriceEdit" runat="server" ControlToValidate="TICKETPRICETextBox" MinimumValue="120" MaximumValue="2400" Type="Currency" ErrorMessage="* Ticket Price must be between 120 and 2400" ForeColor="Red" ValidationGroup="TicketUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RangeValidator>
                </EditItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
    <asp:Panel ID="pnlError" runat="server" CssClass="error-banner" Visible="false" EnableViewState="false">
        <asp:Label ID="lblErrorMessage" runat="server"></asp:Label>
    </asp:Panel>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;TICKET&quot; WHERE &quot;TICKETID&quot; = :TICKETID" InsertCommand="INSERT INTO &quot;TICKET&quot; (&quot;TICKETID&quot;, &quot;BOOKINGDATE&quot;, &quot;BOOKINGTIME&quot;, &quot;BOOKINGSTATUS&quot;, &quot;PAYMENTSTATUS&quot;, &quot;SEATNO&quot;, &quot;TICKETPRICE&quot;) VALUES (:TICKETID, :BOOKINGDATE, :BOOKINGTIME, :BOOKINGSTATUS, :PAYMENTSTATUS, :SEATNO, :TICKETPRICE)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT * FROM &quot;TICKET&quot; ORDER BY &quot;TICKETID&quot;" UpdateCommand="UPDATE &quot;TICKET&quot; SET &quot;BOOKINGDATE&quot; = :BOOKINGDATE, &quot;BOOKINGTIME&quot; = :BOOKINGTIME, &quot;BOOKINGSTATUS&quot; = :BOOKINGSTATUS, &quot;PAYMENTSTATUS&quot; = :PAYMENTSTATUS, &quot;SEATNO&quot; = :SEATNO, &quot;TICKETPRICE&quot; = :TICKETPRICE WHERE &quot;TICKETID&quot; = :TICKETID">
        <DeleteParameters>
            <asp:Parameter Name="TICKETID" Type="Decimal" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="TICKETID" Type="Decimal" />
            <asp:Parameter Name="BOOKINGDATE" Type="DateTime" />
            <asp:Parameter Name="BOOKINGTIME" Type="DateTime" />
            <asp:Parameter Name="BOOKINGSTATUS" Type="String" />
            <asp:Parameter Name="PAYMENTSTATUS" Type="String" />
            <asp:Parameter Name="SEATNO" Type="String" />
            <asp:Parameter Name="TICKETPRICE" Type="Decimal" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="BOOKINGDATE" Type="DateTime" />
            <asp:Parameter Name="BOOKINGTIME" Type="DateTime" />
            <asp:Parameter Name="BOOKINGSTATUS" Type="String" />
            <asp:Parameter Name="PAYMENTSTATUS" Type="String" />
            <asp:Parameter Name="SEATNO" Type="String" />
            <asp:Parameter Name="TICKETPRICE" Type="Decimal" />
            <asp:Parameter Name="TICKETID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>

    <!-- Add New Details Form -->
    <hr style="border-top: 2px solid #A48374;" />
    <h2 class="page-title">Add New Details</h2>
    <p class="page-subtitle">You can insert new ticket details from this form.</p>

    <div class="form-container">
        <asp:FormView ID="FormView1" runat="server" DataKeyNames="TICKETID" DataSourceID="SqlDataSource1" DefaultMode="Insert" OnItemInserted="FormView1_ItemInserted">
            <InsertItemTemplate>
                <div class="row five-cols">
                    <div class="col">
                        <label>TICKETID:</label>
                        <asp:TextBox ID="TICKETIDTextBox" runat="server" Text='<%# Bind("TICKETID") %>' CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="ReqValidatorTicketID" runat="server" ControlToValidate="TICKETIDTextBox" ErrorMessage="* Ticket ID is required" ForeColor="Red" ValidationGroup="TicketInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="CompValidatorTicketID" runat="server" ControlToValidate="TICKETIDTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="* Ticket ID must be a number" ForeColor="Red" ValidationGroup="TicketInsertGroup" Display="Dynamic" CssClass="field-error"></asp:CompareValidator>
                        <asp:RangeValidator ID="RangeValidatorTicketID" runat="server" ControlToValidate="TICKETIDTextBox" MinimumValue="1" MaximumValue="2147483647" Type="Integer" ErrorMessage="* Ticket ID must be a positive number" ForeColor="Red" ValidationGroup="TicketInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RangeValidator>
                    </div>
                    <div class="col">
                        <label>BOOKINGDATE:</label>
                        <asp:TextBox ID="BOOKINGDATETextBox" runat="server" Text='<%# Bind("BOOKINGDATE", "{0:yyyy-MM-dd}") %>' CssClass="form-control" TextMode="Date" />
                        <asp:RequiredFieldValidator ID="ReqValidatorBookingDate" runat="server" ControlToValidate="BOOKINGDATETextBox" ErrorMessage="* Booking Date is required" ForeColor="Red" ValidationGroup="TicketInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                    </div>
                    <div class="col">
                        <label>BOOKINGTIME:</label>
                        <asp:TextBox ID="BOOKINGTIMETextBox" runat="server" Text='<%# Bind("BOOKINGTIME", "{0:HH:mm:ss}") %>' CssClass="form-control" TextMode="Time" step="1" />
                        <asp:RequiredFieldValidator ID="ReqValidatorBookingTime" runat="server" ControlToValidate="BOOKINGTIMETextBox" ErrorMessage="* Booking Time is required" ForeColor="Red" ValidationGroup="TicketInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                    </div>
                    <div class="col">
                        <label>BOOKINGSTATUS:</label>
                        <asp:DropDownList ID="BOOKINGSTATUSDropDown" runat="server" SelectedValue='<%# Bind("BOOKINGSTATUS") %>' CssClass="form-control">
                            <asp:ListItem Text="-- Select --" Value="" />
                            <asp:ListItem Text="Paid" Value="Paid" />
                            <asp:ListItem Text="Booked" Value="Booked" />
                            <asp:ListItem Text="Cancelled" Value="Cancelled" />
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="ReqValidatorBookingStatus" runat="server" ControlToValidate="BOOKINGSTATUSDropDown" ErrorMessage="* Booking Status is required" ForeColor="Red" ValidationGroup="TicketInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                    </div>
                    <div class="col">
                        <label>PAYMENTSTATUS:</label>
                        <asp:DropDownList ID="PAYMENTSTATUSDropDown" runat="server" SelectedValue='<%# Bind("PAYMENTSTATUS") %>' CssClass="form-control">
                            <asp:ListItem Text="-- Select --" Value="" />
                            <asp:ListItem Text="Paid" Value="Paid" />
                            <asp:ListItem Text="Unpaid" Value="Unpaid" />
                            <asp:ListItem Text="Refunded" Value="Refunded" />
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="ReqValidatorPaymentStatus" runat="server" ControlToValidate="PAYMENTSTATUSDropDown" ErrorMessage="* Payment Status is required" ForeColor="Red" ValidationGroup="TicketInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-6">
                        <label>SEATNO:</label>
                        <asp:TextBox ID="SEATNOTextBox" runat="server" Text='<%# Bind("SEATNO") %>' CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="ReqValidatorSeatNo" runat="server" ControlToValidate="SEATNOTextBox" ErrorMessage="* Seat No is required" ForeColor="Red" ValidationGroup="TicketInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                    </div>
                    <div class="col-md-6">
                        <label>TICKETPRICE:</label>
                        <asp:TextBox ID="TICKETPRICETextBox" runat="server" Text='<%# Bind("TICKETPRICE") %>' CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="ReqValidatorTicketPrice" runat="server" ControlToValidate="TICKETPRICETextBox" ErrorMessage="* Ticket Price is required" ForeColor="Red" ValidationGroup="TicketInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="CompValidatorTicketPrice" runat="server" ControlToValidate="TICKETPRICETextBox" Operator="DataTypeCheck" Type="Currency" ErrorMessage="* Ticket Price must be a number" ForeColor="Red" ValidationGroup="TicketInsertGroup" Display="Dynamic" CssClass="field-error"></asp:CompareValidator>
                        <asp:RangeValidator ID="RangeValidatorTicketPrice" runat="server" ControlToValidate="TICKETPRICETextBox" MinimumValue="120" MaximumValue="2400" Type="Currency" ErrorMessage="* Ticket Price must be between 120 and 2400" ForeColor="Red" ValidationGroup="TicketInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RangeValidator>
                    </div>
                </div>
                <div class="row button-row">
                    <div class="col">
                        <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" ValidationGroup="TicketInsertGroup" CommandName="Insert" Text="Insert" CssClass="btn btn-brown btn-sm" />
                        &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-grey btn-sm" />
                    </div>
                </div>
            </InsertItemTemplate>
        </asp:FormView>
    </div>
</asp:Content>
