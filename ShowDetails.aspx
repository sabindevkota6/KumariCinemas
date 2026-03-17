<%@ Page Title="Show Details - KumariCinemas" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ShowDetails.aspx.cs" Inherits="Sabin_DAWD.ShowDetails" %>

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
        /* 5 fields per row format for insert form on desktop */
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
            width: 110px;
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
    <h2 class="page-title">Show Details</h2>
    <p class="page-subtitle">You can view, edit and add show details from this page.</p>
    <hr style="border-top: 2px solid #A48374;" />

    <!-- Show Details Table -->
    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AutoGenerateColumns="False" DataKeyNames="SHOWID" DataSourceID="SqlDataSource1" CssClass="table table-bordered" UseAccessibleHeader="True" OnRowDataBound="GridView1_RowDataBound" OnRowDeleted="GridView1_RowDeleted">
        <HeaderStyle BackColor="#A48374" ForeColor="White" Font-Bold="True" />
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ValidationGroup="ShowUpdateGroup" />
            <asp:BoundField DataField="SHOWID" HeaderText="SHOWID" ReadOnly="True" SortExpression="SHOWID" />
            <asp:TemplateField HeaderText="SHOWDATE" SortExpression="SHOWDATE">
                <ItemTemplate><%# Eval("SHOWDATE", "{0:MM/dd/yyyy}") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="SHOWDATETextBox" runat="server" Text='<%# Bind("SHOWDATE", "{0:yyyy-MM-dd}") %>' CssClass="form-control" TextMode="Date" />
                    <asp:RequiredFieldValidator ID="ReqValidatorShowDateEdit" runat="server" ControlToValidate="SHOWDATETextBox" ErrorMessage="* Show Date is required" ForeColor="Red" ValidationGroup="ShowUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="CompValidatorShowDateEdit" runat="server" ControlToValidate="SHOWDATETextBox" Operator="DataTypeCheck" Type="Date" ErrorMessage="* Invalid Date" ForeColor="Red" ValidationGroup="ShowUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:CompareValidator>
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="SHOWTIME" SortExpression="SHOWTIME">
                <ItemTemplate><%# Eval("SHOWTIME", "{0:hh:mm:ss tt}") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="SHOWTIMETextBox" runat="server" Text='<%# Bind("SHOWTIME", "{0:HH:mm:ss}") %>' CssClass="form-control" TextMode="Time" step="1" />
                    <asp:RequiredFieldValidator ID="ReqValidatorShowTimeEdit" runat="server" ControlToValidate="SHOWTIMETextBox" ErrorMessage="* Show Time is required" ForeColor="Red" ValidationGroup="ShowUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="ISPUBLICHOLIDAY" SortExpression="ISPUBLICHOLIDAY">
                <ItemTemplate><%# Eval("ISPUBLICHOLIDAY") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:DropDownList ID="ISPUBLICHOLIDAYDropDown" runat="server" SelectedValue='<%# Bind("ISPUBLICHOLIDAY") %>' CssClass="form-control">
                        <asp:ListItem Text="-- Select --" Value="" />
                        <asp:ListItem Text="Y" Value="Y" />
                        <asp:ListItem Text="N" Value="N" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="ReqValidatorIsPublicEdit" runat="server" ControlToValidate="ISPUBLICHOLIDAYDropDown" ErrorMessage="* Public Holiday info is required" ForeColor="Red" ValidationGroup="ShowUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="BASEPRICE" SortExpression="BASEPRICE">
                <ItemTemplate><%# Eval("BASEPRICE") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="BASEPRICETextBox" runat="server" Text='<%# Bind("BASEPRICE") %>' CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="ReqValidatorBasePriceEdit" runat="server" ControlToValidate="BASEPRICETextBox" ErrorMessage="* Base Price is required" ForeColor="Red" ValidationGroup="ShowUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="CompValidatorBasePriceEdit" runat="server" ControlToValidate="BASEPRICETextBox" Operator="DataTypeCheck" Type="Currency" ErrorMessage="* Price must be a number" ForeColor="Red" ValidationGroup="ShowUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:CompareValidator>
                    <asp:RangeValidator ID="RangeValidatorBasePriceEdit" runat="server" ControlToValidate="BASEPRICETextBox" MinimumValue="120" MaximumValue="1800" Type="Currency" ErrorMessage="* Price must be between120 and1800" ForeColor="Red" ValidationGroup="ShowUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RangeValidator>
                </EditItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
    <asp:Panel ID="pnlError" runat="server" CssClass="error-banner" Visible="false" EnableViewState="false">
        <asp:Label ID="lblErrorMessage" runat="server"></asp:Label>
    </asp:Panel>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;SHOW&quot; WHERE &quot;SHOWID&quot; = :SHOWID" InsertCommand="INSERT INTO &quot;SHOW&quot; (&quot;SHOWID&quot;, &quot;SHOWDATE&quot;, &quot;SHOWTIME&quot;, &quot;ISPUBLICHOLIDAY&quot;, &quot;BASEPRICE&quot;) VALUES (:SHOWID, :SHOWDATE, :SHOWTIME, :ISPUBLICHOLIDAY, :BASEPRICE)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT * FROM &quot;SHOW&quot; ORDER BY &quot;SHOWID&quot;" UpdateCommand="UPDATE &quot;SHOW&quot; SET &quot;SHOWDATE&quot; = :SHOWDATE, &quot;SHOWTIME&quot; = :SHOWTIME, &quot;ISPUBLICHOLIDAY&quot; = :ISPUBLICHOLIDAY, &quot;BASEPRICE&quot; = :BASEPRICE WHERE &quot;SHOWID&quot; = :SHOWID">
        <DeleteParameters>
            <asp:Parameter Name="SHOWID" Type="Decimal" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="SHOWID" Type="Decimal" />
            <asp:Parameter Name="SHOWDATE" Type="DateTime" />
            <asp:Parameter Name="SHOWTIME" Type="DateTime" />
            <asp:Parameter Name="ISPUBLICHOLIDAY" Type="String" />
            <asp:Parameter Name="BASEPRICE" Type="Decimal" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="SHOWDATE" Type="DateTime" />
            <asp:Parameter Name="SHOWTIME" Type="DateTime" />
            <asp:Parameter Name="ISPUBLICHOLIDAY" Type="String" />
            <asp:Parameter Name="BASEPRICE" Type="Decimal" />
            <asp:Parameter Name="SHOWID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>

    <!-- Add New Details Form -->
    <hr style="border-top: 2px solid #A48374;" />
    <h2 class="page-title">Add New Details</h2>
    <p class="page-subtitle">You can insert new show details from this form.</p>

    <div class="form-container">
        <asp:FormView ID="FormView1" runat="server" DataKeyNames="SHOWID" DataSourceID="SqlDataSource1" DefaultMode="Insert" OnItemInserted="FormView1_ItemInserted">
            <InsertItemTemplate>
                <div class="row five-cols">
                    <div class="col">
                        <label>SHOWID:</label>
                        <asp:TextBox ID="SHOWIDTextBox" runat="server" Text='<%# Bind("SHOWID") %>' CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="ReqValidatorShowID" runat="server" ControlToValidate="SHOWIDTextBox" ErrorMessage="* Show ID is required" ForeColor="Red" ValidationGroup="ShowInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="CompValidatorShowID" runat="server" ControlToValidate="SHOWIDTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="* Show ID must be a number" ForeColor="Red" ValidationGroup="ShowInsertGroup" Display="Dynamic" CssClass="field-error"></asp:CompareValidator>
                        <asp:RangeValidator ID="RangeValidatorShowID" runat="server" ControlToValidate="SHOWIDTextBox" MinimumValue="1" MaximumValue="2147483647" Type="Integer" ErrorMessage="* Show ID must be a positive number" ForeColor="Red" ValidationGroup="ShowInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RangeValidator>
                    </div>
                    <div class="col">
                        <label>SHOWDATE:</label>
                        <asp:TextBox ID="SHOWDATETextBox" runat="server" Text='<%# Bind("SHOWDATE", "{0:yyyy-MM-dd}") %>' CssClass="form-control" TextMode="Date" />
                        <asp:RequiredFieldValidator ID="ReqValidatorShowDate" runat="server" ControlToValidate="SHOWDATETextBox" ErrorMessage="* Show Date is required" ForeColor="Red" ValidationGroup="ShowInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="CompValidatorShowDate" runat="server" ControlToValidate="SHOWDATETextBox" Operator="DataTypeCheck" Type="Date" ErrorMessage="* Invalid Date" ForeColor="Red" ValidationGroup="ShowInsertGroup" Display="Dynamic" CssClass="field-error"></asp:CompareValidator>
                    </div>
                    <div class="col">
                        <label>SHOWTIME:</label>
                        <asp:TextBox ID="SHOWTIMETextBox" runat="server" Text='<%# Bind("SHOWTIME", "{0:HH:mm:ss}") %>' CssClass="form-control" TextMode="Time" step="1" />
                        <asp:RequiredFieldValidator ID="ReqValidatorShowTime" runat="server" ControlToValidate="SHOWTIMETextBox" ErrorMessage="* Show Time is required" ForeColor="Red" ValidationGroup="ShowInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                    </div>
                    <div class="col">
                        <label>ISPUBLICHOLIDAY:</label>
                        <asp:DropDownList ID="ISPUBLICHOLIDAYDropDown" runat="server" SelectedValue='<%# Bind("ISPUBLICHOLIDAY") %>' CssClass="form-control">
                            <asp:ListItem Text="-- Select --" Value="" />
                            <asp:ListItem Text="Y" Value="Y" />
                            <asp:ListItem Text="N" Value="N" />
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="ReqValidatorIsPublic" runat="server" ControlToValidate="ISPUBLICHOLIDAYDropDown" ErrorMessage="* Public Holiday info is required" ForeColor="Red" ValidationGroup="ShowInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                    </div>
                    <div class="col">
                        <label>BASEPRICE:</label>
                        <asp:TextBox ID="BASEPRICETextBox" runat="server" Text='<%# Bind("BASEPRICE") %>' CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="ReqValidatorBasePrice" runat="server" ControlToValidate="BASEPRICETextBox" ErrorMessage="* Base Price is required" ForeColor="Red" ValidationGroup="ShowInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="CompValidatorBasePrice" runat="server" ControlToValidate="BASEPRICETextBox" Operator="DataTypeCheck" Type="Currency" ErrorMessage="* Price must be a number" ForeColor="Red" ValidationGroup="ShowInsertGroup" Display="Dynamic" CssClass="field-error"></asp:CompareValidator>
                        <asp:RangeValidator ID="RangeValidatorBasePrice" runat="server" ControlToValidate="BASEPRICETextBox" MinimumValue="120" MaximumValue="1800" Type="Currency" ErrorMessage="* Price must be between 120 and 1800" ForeColor="Red" ValidationGroup="ShowInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RangeValidator>
                    </div>
                </div>
                <div class="row button-row">
                    <div class="col">
                        <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" ValidationGroup="ShowInsertGroup" CommandName="Insert" Text="Insert" CssClass="btn btn-brown btn-sm" />
                        &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-grey btn-sm" />
                    </div>
                </div>
            </InsertItemTemplate>
        </asp:FormView>
    </div>
</asp:Content>
