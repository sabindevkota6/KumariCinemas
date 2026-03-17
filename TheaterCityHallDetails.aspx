<%@ Page Title="Theater City Hall Details - KumariCinemas" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TheaterCityHallDetails.aspx.cs" Inherits="Sabin_DAWD.TheaterCityHallDetails" %>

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
    .section-title {
        font-size: 18px;
        font-weight: bold;
        color: #A48374;
        margin-bottom: 4px;
    }
    .section-subtitle {
        color: #999999;
        font-size: 13px;
        margin-bottom: 15px;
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
    .table-container,
    .form-container {
        background-color: #ffffff;
        color: #333333;
        padding: 20px;
        border-radius: 8px;
        margin-top: 20px;
        border: 1px solid #e0d5c7;
        font-size: 13px;
        overflow-x: auto;
    }
    .table th, .table td {
        white-space: nowrap;
    }
    .form-container {
        min-height: 0;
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
    .form-container input[type="text"],
    .form-container .form-control {
        padding: 6px 12px;
        border: 1px solid #d5c8b8;
        border-radius: 4px;
        font-size: 13px;
        margin-bottom: 12px;
    }
    .table input[type="text"] {
        width: 90px;
        padding: 4px 6px;
        font-size: 12px;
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
    <h2 class="page-title">Theater City Hall Details</h2>
    <p class="page-subtitle">You can view, edit and add theater and hall details from this page.</p>
    <hr style="border-top: 2px solid #A48374;" />

    <!-- Details Sections -->
    <div class="row">
    <div class="col-md-6">
        <div class="table-container">
            <h3 class="section-title">Theater Details</h3>
            <p class="section-subtitle">You can view and edit theater details here.</p>
            <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AutoGenerateColumns="False" DataKeyNames="THEATERID" DataSourceID="SqlDataSource1" CssClass="table table-bordered" UseAccessibleHeader="True" OnRowDataBound="GridView1_RowDataBound" OnRowDeleted="GridView1_RowDeleted">
                <HeaderStyle BackColor="#A48374" ForeColor="White" Font-Bold="True" />
                <Columns>
                    <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ValidationGroup="TheaterUpdateGroup" />
                    <asp:BoundField DataField="THEATERID" HeaderText="THEATERID" ReadOnly="True" SortExpression="THEATERID" />
                    <asp:TemplateField HeaderText="THEATERNAME" SortExpression="THEATERNAME">
                        <ItemTemplate><%# Eval("THEATERNAME") %></ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="THEATERNAMETextBox" runat="server" Text='<%# Bind("THEATERNAME") %>' CssClass="form-control" />
                            <asp:RequiredFieldValidator ID="ReqValidatorTheaterNameEdit" runat="server" ControlToValidate="THEATERNAMETextBox" ErrorMessage="* Name is required" ForeColor="Red" ValidationGroup="TheaterUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="THEATERCITY" SortExpression="THEATERCITY">
                        <ItemTemplate><%# Eval("THEATERCITY") %></ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="THEATERCITYTextBox" runat="server" Text='<%# Bind("THEATERCITY") %>' CssClass="form-control" />
                            <asp:RequiredFieldValidator ID="ReqValidatorTheaterCityEdit" runat="server" ControlToValidate="THEATERCITYTextBox" ErrorMessage="* City is required" ForeColor="Red" ValidationGroup="TheaterUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                        </EditItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
            <asp:Panel ID="pnlErrorTheater" runat="server" CssClass="error-banner" Visible="false" EnableViewState="false">
                <asp:Label ID="lblErrorMessageTheater" runat="server"></asp:Label>
            </asp:Panel>
        </div>
    </div>
    <div class="col-md-6">
        <div class="table-container">
            <h3 class="section-title">Hall Details</h3>
            <p class="section-subtitle">You can view and edit hall details here.</p>
            <asp:GridView ID="GridView2" runat="server" AllowPaging="True" AutoGenerateColumns="False" DataKeyNames="HALLID" DataSourceID="SqlDataSource2" CssClass="table table-bordered" UseAccessibleHeader="True" OnRowDataBound="GridView2_RowDataBound" OnRowDeleted="GridView2_RowDeleted">
                <HeaderStyle BackColor="#A48374" ForeColor="White" Font-Bold="True" />
                <Columns>
                    <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ValidationGroup="HallUpdateGroup" />
                    <asp:BoundField DataField="HALLID" HeaderText="HALLID" ReadOnly="True" SortExpression="HALLID" />
                    <asp:TemplateField HeaderText="HALLNAME" SortExpression="HALLNAME">
                        <ItemTemplate><%# Eval("HALLNAME") %></ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="HALLNAMETextBox" runat="server" Text='<%# Bind("HALLNAME") %>' CssClass="form-control" />
                            <asp:RequiredFieldValidator ID="ReqValidatorHallNameEdit" runat="server" ControlToValidate="HALLNAMETextBox" ErrorMessage="* Hall Name is required" ForeColor="Red" ValidationGroup="HallUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="HALLCAPACITY" SortExpression="HALLCAPACITY">
                        <ItemTemplate><%# Eval("HALLCAPACITY") %></ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="HALLCAPACITYTextBox" runat="server" Text='<%# Bind("HALLCAPACITY") %>' CssClass="form-control" />
                            <asp:RequiredFieldValidator ID="ReqValidatorHallCapacityEdit" runat="server" ControlToValidate="HALLCAPACITYTextBox" ErrorMessage="* Capacity is required" ForeColor="Red" ValidationGroup="HallUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                             <asp:CompareValidator ID="CompValidatorHallCapacityEdit" runat="server" ControlToValidate="HALLCAPACITYTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="* Capacity must be a number" ForeColor="Red" ValidationGroup="HallUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:CompareValidator>
                             <asp:RangeValidator ID="RangeValidatorHallCapacityEdit" runat="server" ControlToValidate="HALLCAPACITYTextBox" MinimumValue="80" MaximumValue="500" Type="Integer" ErrorMessage="* Capacity must be between 80 and 500" ForeColor="Red" ValidationGroup="HallUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RangeValidator>
                        </EditItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
            <asp:Panel ID="pnlErrorHall" runat="server" CssClass="error-banner" Visible="false" EnableViewState="false">
                <asp:Label ID="lblErrorMessageHall" runat="server"></asp:Label>
            </asp:Panel>
        </div>
    </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;THEATER&quot; WHERE &quot;THEATERID&quot; = :THEATERID" InsertCommand="INSERT INTO &quot;THEATER&quot; (&quot;THEATERID&quot;, &quot;THEATERNAME&quot;, &quot;THEATERCITY&quot;) VALUES (:THEATERID, :THEATERNAME, :THEATERCITY)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT * FROM &quot;THEATER&quot; ORDER BY &quot;THEATERID&quot;" UpdateCommand="UPDATE &quot;THEATER&quot; SET &quot;THEATERNAME&quot; = :THEATERNAME, &quot;THEATERCITY&quot; = :THEATERCITY WHERE &quot;THEATERID&quot; = :THEATERID">
        <DeleteParameters>
            <asp:Parameter Name="THEATERID" Type="Decimal" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="THEATERID" Type="Decimal" />
            <asp:Parameter Name="THEATERNAME" Type="String" />
            <asp:Parameter Name="THEATERCITY" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="THEATERNAME" Type="String" />
            <asp:Parameter Name="THEATERCITY" Type="String" />
            <asp:Parameter Name="THEATERID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;HALL&quot; WHERE &quot;HALLID&quot; = :HALLID" InsertCommand="INSERT INTO &quot;HALL&quot; (&quot;HALLID&quot;, &quot;HALLNAME&quot;, &quot;HALLCAPACITY&quot;) VALUES (:HALLID, :HALLNAME, :HALLCAPACITY)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT * FROM &quot;HALL&quot; ORDER BY &quot;HALLID&quot;" UpdateCommand="UPDATE &quot;HALL&quot; SET &quot;HALLNAME&quot; = :HALLNAME, &quot;HALLCAPACITY&quot; = :HALLCAPACITY WHERE &quot;HALLID&quot; = :HALLID">
        <DeleteParameters>
            <asp:Parameter Name="HALLID" Type="Decimal" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="HALLID" Type="Decimal" />
            <asp:Parameter Name="HALLNAME" Type="String" />
            <asp:Parameter Name="HALLCAPACITY" Type="Decimal" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="HALLNAME" Type="String" />
            <asp:Parameter Name="HALLCAPACITY" Type="Decimal" />
            <asp:Parameter Name="HALLID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>

    <!-- Add New Details Forms -->
    <hr style="border-top: 2px solid #A48374;" />
    <div class="row">
    <div class="col-md-6">
        <h2 class="page-title">Add New Theater</h2>
        <p class="page-subtitle">You can insert new theater details from this form.</p>
        <div class="form-container">
            <asp:FormView ID="FormView1" runat="server" DataKeyNames="THEATERID" DataSourceID="SqlDataSource1" DefaultMode="Insert" OnItemInserted="FormView1_ItemInserted">
                <InsertItemTemplate>
                    <div class="row">
                        <div class="col-md-4">
                            <label>THEATERID:</label>
                            <asp:TextBox ID="THEATERIDTextBox" runat="server" Text='<%# Bind("THEATERID") %>' CssClass="form-control" />
                            <asp:RequiredFieldValidator ID="ReqValidatorTheaterID" runat="server" ControlToValidate="THEATERIDTextBox" ErrorMessage="* Theater ID is required" ForeColor="Red" ValidationGroup="TheaterInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                            <asp:CompareValidator ID="CompValidatorTheaterID" runat="server" ControlToValidate="THEATERIDTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="* Theater ID must be a number" ForeColor="Red" ValidationGroup="TheaterInsertGroup" Display="Dynamic" CssClass="field-error"></asp:CompareValidator>
                            <asp:RangeValidator ID="RangeValidatorTheaterID" runat="server" ControlToValidate="THEATERIDTextBox" MinimumValue="1" MaximumValue="2147483647" Type="Integer" ErrorMessage="* Theater ID must be a positive number" ForeColor="Red" ValidationGroup="TheaterInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RangeValidator>
                        </div>
                        <div class="col-md-4">
                            <label>THEATERNAME:</label>
                            <asp:TextBox ID="THEATERNAMETextBox" runat="server" Text='<%# Bind("THEATERNAME") %>' CssClass="form-control" />
                            <asp:RequiredFieldValidator ID="ReqValidatorTheaterName" runat="server" ControlToValidate="THEATERNAMETextBox" ErrorMessage="* Name is required" ForeColor="Red" ValidationGroup="TheaterInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                        </div>
                        <div class="col-md-4">
                            <label>THEATERCITY:</label>
                            <asp:TextBox ID="THEATERCITYTextBox" runat="server" Text='<%# Bind("THEATERCITY") %>' CssClass="form-control" />
                            <asp:RequiredFieldValidator ID="ReqValidatorTheaterCity" runat="server" ControlToValidate="THEATERCITYTextBox" ErrorMessage="* City is required" ForeColor="Red" ValidationGroup="TheaterInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                        </div>
                    </div>
                    <div class="row button-row">
                        <div class="col">
                            <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" ValidationGroup="TheaterInsertGroup" CommandName="Insert" Text="Insert" CssClass="btn btn-brown btn-sm" />
                            &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-grey btn-sm" />
                        </div>
                    </div>
                </InsertItemTemplate>
            </asp:FormView>
        </div>
    </div>
    <div class="col-md-6">
        <h2 class="page-title">Add New Hall</h2>
        <p class="page-subtitle">You can insert new hall details from this form.</p>
        <div class="form-container">
            <asp:FormView ID="FormView2" runat="server" DataKeyNames="HALLID" DataSourceID="SqlDataSource2" DefaultMode="Insert" OnItemInserted="FormView2_ItemInserted">
                <InsertItemTemplate>
                    <div class="row">
                        <div class="col-md-4">
                            <label>HALLID:</label>
                            <asp:TextBox ID="HALLIDTextBox" runat="server" Text='<%# Bind("HALLID") %>' CssClass="form-control" />
                            <asp:RequiredFieldValidator ID="ReqValidatorHallID" runat="server" ControlToValidate="HALLIDTextBox" ErrorMessage="* Hall ID is required" ForeColor="Red" ValidationGroup="HallInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                            <asp:CompareValidator ID="CompValidatorHallID" runat="server" ControlToValidate="HALLIDTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="* Hall ID must be a number" ForeColor="Red" ValidationGroup="HallInsertGroup" Display="Dynamic" CssClass="field-error"></asp:CompareValidator>
                            <asp:RangeValidator ID="RangeValidatorHallID" runat="server" ControlToValidate="HALLIDTextBox" MinimumValue="1" MaximumValue="2147483647" Type="Integer" ErrorMessage="* Hall ID must be a positive number" ForeColor="Red" ValidationGroup="HallInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RangeValidator>
                        </div>
                        <div class="col-md-4">
                            <label>HALLNAME:</label>
                            <asp:TextBox ID="HALLNAMETextBox" runat="server" Text='<%# Bind("HALLNAME") %>' CssClass="form-control" />
                            <asp:RequiredFieldValidator ID="ReqValidatorHallName" runat="server" ControlToValidate="HALLNAMETextBox" ErrorMessage="* Hall Name is required" ForeColor="Red" ValidationGroup="HallInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                        </div>
                        <div class="col-md-4">
                            <label>HALLCAPACITY:</label>
                            <asp:TextBox ID="HALLCAPACITYTextBox" runat="server" Text='<%# Bind("HALLCAPACITY") %>' CssClass="form-control" />
                            <asp:RequiredFieldValidator ID="ReqValidatorHallCapacity" runat="server" ControlToValidate="HALLCAPACITYTextBox" ErrorMessage="* Capacity is required" ForeColor="Red" ValidationGroup="HallInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                             <asp:CompareValidator ID="CompValidatorHallCapacity" runat="server" ControlToValidate="HALLCAPACITYTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="* Capacity must be a number" ForeColor="Red" ValidationGroup="HallInsertGroup" Display="Dynamic" CssClass="field-error"></asp:CompareValidator>
                             <asp:RangeValidator ID="RangeValidatorHallCapacity" runat="server" ControlToValidate="HALLCAPACITYTextBox" MinimumValue="80" MaximumValue="500" Type="Integer" ErrorMessage="* Capacity must be between 80 and 500" ForeColor="Red" ValidationGroup="HallInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RangeValidator>
                        </div>
                    </div>
                    <div class="row button-row">
                        <div class="col">
                            <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" ValidationGroup="HallInsertGroup" CommandName="Insert" Text="Insert" CssClass="btn btn-brown btn-sm" />
                            &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-grey btn-sm" />
                        </div>
                    </div>
                </InsertItemTemplate>
            </asp:FormView>
        </div>
    </div>
    </div>
</asp:Content>
