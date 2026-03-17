<%@ Page Title="Movie Details - KumariCinemas" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MovieDetails.aspx.cs" Inherits="Sabin_DAWD.employee" %>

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
        .table select.form-control {
            width: 90px;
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
    <h2 class="page-title">Movie Details</h2>
    <p class="page-subtitle">You can view, edit and add movie details from this page.</p>
    <hr style="border-top: 2px solid #A48374;" />

    <!-- Movie Details Table -->
    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AutoGenerateColumns="False" DataKeyNames="MOVIEID" DataSourceID="SqlDataSource1" CssClass="table table-bordered" UseAccessibleHeader="True" OnRowDataBound="GridView1_RowDataBound" OnRowDeleted="GridView1_RowDeleted">
        <HeaderStyle BackColor="#A48374" ForeColor="White" Font-Bold="True" />
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ValidationGroup="MovieUpdateGroup" />
            <asp:BoundField DataField="MOVIEID" HeaderText="MOVIEID" ReadOnly="True" SortExpression="MOVIEID" />
            <asp:TemplateField HeaderText="MOVIETITLE" SortExpression="MOVIETITLE">
                <ItemTemplate><%# Eval("MOVIETITLE") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="MOVIETITLETextBox" runat="server" Text='<%# Bind("MOVIETITLE") %>' CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="ReqValidatorTitleEdit" runat="server" ControlToValidate="MOVIETITLETextBox" ErrorMessage="* Title is required" ForeColor="Red" ValidationGroup="MovieUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="DURATION" SortExpression="DURATION">
                <ItemTemplate><%# Eval("DURATION") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="DURATIONTextBox" runat="server" Text='<%# Bind("DURATION") %>' CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="ReqValidatorDurationEdit" runat="server" ControlToValidate="DURATIONTextBox" ErrorMessage="* Duration is required" ForeColor="Red" ValidationGroup="MovieUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="RegExpValidatorDurationEdit" runat="server" ControlToValidate="DURATIONTextBox" ValidationExpression="^\d+ mins$" ErrorMessage="* Format must be '120 mins'" ForeColor="Red" ValidationGroup="MovieUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RegularExpressionValidator>
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="LANGUAGE" SortExpression="LANGUAGE">
                <ItemTemplate><%# Eval("LANGUAGE") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="LANGUAGETextBox" runat="server" Text='<%# Bind("LANGUAGE") %>' CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="ReqValidatorLanguageEdit" runat="server" ControlToValidate="LANGUAGETextBox" ErrorMessage="* Language is required" ForeColor="Red" ValidationGroup="MovieUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="GENRE" SortExpression="GENRE">
                <ItemTemplate><%# Eval("GENRE") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="GENRETextBox" runat="server" Text='<%# Bind("GENRE") %>' CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="ReqValidatorGenreEdit" runat="server" ControlToValidate="GENRETextBox" ErrorMessage="* Genre is required" ForeColor="Red" ValidationGroup="MovieUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="MOVIERELEASEDATE" SortExpression="MOVIERELEASEDATE">
                <ItemTemplate><%# Eval("MOVIERELEASEDATE", "{0:MM/dd/yyyy}") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="MOVIERELEASEDATETextBox" runat="server" Text='<%# Bind("MOVIERELEASEDATE", "{0:yyyy-MM-dd}") %>' CssClass="form-control" TextMode="Date" />
                    <asp:RequiredFieldValidator ID="ReqValidatorReleaseDateEdit" runat="server" ControlToValidate="MOVIERELEASEDATETextBox" ErrorMessage="* Release Date is required" ForeColor="Red" ValidationGroup="MovieUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="ISNEWRELEASEWEEK" SortExpression="ISNEWRELEASEWEEK">
                <ItemTemplate><%# Eval("ISNEWRELEASEWEEK") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:DropDownList ID="ISNEWRELEASEWEEKDropDown" runat="server" SelectedValue='<%# Bind("ISNEWRELEASEWEEK") %>' CssClass="form-control">
                        <asp:ListItem Text="-- Select --" Value="" />
                        <asp:ListItem Text="Y" Value="Y" />
                        <asp:ListItem Text="N" Value="N" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="ReqValidatorIsNewReleaseEdit" runat="server" ControlToValidate="ISNEWRELEASEWEEKDropDown" ErrorMessage="* New Release info is required" ForeColor="Red" ValidationGroup="MovieUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                </EditItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
    <asp:Panel ID="pnlError" runat="server" CssClass="error-banner" Visible="false" EnableViewState="false">
        <asp:Label ID="lblErrorMessage" runat="server"></asp:Label>
    </asp:Panel>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;MOVIE&quot; WHERE &quot;MOVIEID&quot; = :MOVIEID" InsertCommand="INSERT INTO &quot;MOVIE&quot; (&quot;MOVIEID&quot;, &quot;MOVIETITLE&quot;, &quot;DURATION&quot;, &quot;LANGUAGE&quot;, &quot;GENRE&quot;, &quot;MOVIERELEASEDATE&quot;, &quot;ISNEWRELEASEWEEK&quot;) VALUES (:MOVIEID, :MOVIETITLE, :DURATION, :LANGUAGE, :GENRE, :MOVIERELEASEDATE, :ISNEWRELEASEWEEK)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT * FROM &quot;MOVIE&quot; ORDER BY &quot;MOVIEID&quot;" UpdateCommand="UPDATE &quot;MOVIE&quot; SET &quot;MOVIETITLE&quot; = :MOVIETITLE, &quot;DURATION&quot; = :DURATION, &quot;LANGUAGE&quot; = :LANGUAGE, &quot;GENRE&quot; = :GENRE, &quot;MOVIERELEASEDATE&quot; = :MOVIERELEASEDATE, &quot;ISNEWRELEASEWEEK&quot; = :ISNEWRELEASEWEEK WHERE &quot;MOVIEID&quot; = :MOVIEID">
        <DeleteParameters>
            <asp:Parameter Name="MOVIEID" Type="Decimal" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="MOVIEID" Type="Decimal" />
            <asp:Parameter Name="MOVIETITLE" Type="String" />
            <asp:Parameter Name="DURATION" Type="String" />
            <asp:Parameter Name="LANGUAGE" Type="String" />
            <asp:Parameter Name="GENRE" Type="String" />
            <asp:Parameter Name="MOVIERELEASEDATE" Type="DateTime" />
            <asp:Parameter Name="ISNEWRELEASEWEEK" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="MOVIETITLE" Type="String" />
            <asp:Parameter Name="DURATION" Type="String" />
            <asp:Parameter Name="LANGUAGE" Type="String" />
            <asp:Parameter Name="GENRE" Type="String" />
            <asp:Parameter Name="MOVIERELEASEDATE" Type="DateTime" />
            <asp:Parameter Name="ISNEWRELEASEWEEK" Type="String" />
            <asp:Parameter Name="MOVIEID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>

    <!-- Add New Details Form -->
    <hr style="border-top: 2px solid #A48374;" />
    <h2 class="page-title">Add New Details</h2>
    <p class="page-subtitle">You can insert new movie details from this form.</p>

    <div class="form-container">
        <asp:FormView ID="FormView1" runat="server" DataKeyNames="MOVIEID" DataSourceID="SqlDataSource1" DefaultMode="Insert" OnPageIndexChanging="FormView1_PageIndexChanging" OnItemInserted="FormView1_ItemInserted">
            <InsertItemTemplate>
                <div class="row">
                    <div class="col">
                        <label>MOVIEID:</label>
                        <asp:TextBox ID="MOVIEIDTextBox" runat="server" Text='<%# Bind("MOVIEID") %>' CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="ReqValidatorMovieID" runat="server" ControlToValidate="MOVIEIDTextBox" ErrorMessage="* Movie ID is required" ForeColor="Red" ValidationGroup="MovieInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="CompValidatorMovieID" runat="server" ControlToValidate="MOVIEIDTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="* Movie ID must be a number" ForeColor="Red" ValidationGroup="MovieInsertGroup" Display="Dynamic" CssClass="field-error"></asp:CompareValidator>
                        <asp:RangeValidator ID="RangeValidatorMovieID" runat="server" ControlToValidate="MOVIEIDTextBox" MinimumValue="1" MaximumValue="2147483647" Type="Integer" ErrorMessage="* Movie ID must be a positive number" ForeColor="Red" ValidationGroup="MovieInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RangeValidator>
                    </div>
                    <div class="col">
                        <label>MOVIETITLE:</label>
                        <asp:TextBox ID="MOVIETITLETextBox" runat="server" Text='<%# Bind("MOVIETITLE") %>' CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="ReqValidatorTitle" runat="server" ControlToValidate="MOVIETITLETextBox" ErrorMessage="* Title is required" ForeColor="Red" ValidationGroup="MovieInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                    </div>
                    <div class="col">
                        <label>DURATION:</label>
                        <asp:TextBox ID="DURATIONTextBox" runat="server" Text='<%# Bind("DURATION") %>' CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="ReqValidatorDuration" runat="server" ControlToValidate="DURATIONTextBox" ErrorMessage="* Duration is required" ForeColor="Red" ValidationGroup="MovieInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegExpValidatorDuration" runat="server" ControlToValidate="DURATIONTextBox" ValidationExpression="^\d+ mins$" ErrorMessage="* Format must be '120 mins'" ForeColor="Red" ValidationGroup="MovieInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RegularExpressionValidator>
                    </div>
                    <div class="col">
                        <label>LANGUAGE:</label>
                        <asp:TextBox ID="LANGUAGETextBox" runat="server" Text='<%# Bind("LANGUAGE") %>' CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="ReqValidatorLanguage" runat="server" ControlToValidate="LANGUAGETextBox" ErrorMessage="* Language is required" ForeColor="Red" ValidationGroup="MovieInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                    </div>
                    <div class="col">
                        <label>GENRE:</label>
                        <asp:TextBox ID="GENRETextBox" runat="server" Text='<%# Bind("GENRE") %>' CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="ReqValidatorGenre" runat="server" ControlToValidate="GENRETextBox" ErrorMessage="* Genre is required" ForeColor="Red" ValidationGroup="MovieInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                    </div>
                </div>
                <div class="row">
                    <div class="col">
                        <label>MOVIERELEASEDATE:</label>
                        <asp:TextBox ID="MOVIERELEASEDATETextBox" runat="server" Text='<%# Bind("MOVIERELEASEDATE", "{0:yyyy-MM-dd}") %>' CssClass="form-control" TextMode="Date" />
                        <asp:RequiredFieldValidator ID="ReqValidatorReleaseDate" runat="server" ControlToValidate="MOVIERELEASEDATETextBox" ErrorMessage="* Release Date is required" ForeColor="Red" ValidationGroup="MovieInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                    </div>
                    <div class="col">
                        <label>ISNEWRELEASEWEEK:</label>
                        <asp:DropDownList ID="ISNEWRELEASEWEEKDropDown" runat="server" SelectedValue='<%# Bind("ISNEWRELEASEWEEK") %>' CssClass="form-control">
                            <asp:ListItem Text="-- Select --" Value="" />
                            <asp:ListItem Text="Y" Value="Y" />
                            <asp:ListItem Text="N" Value="N" />
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="ReqValidatorIsNewRelease" runat="server" ControlToValidate="ISNEWRELEASEWEEKDropDown" ErrorMessage="* New Release info is required" ForeColor="Red" ValidationGroup="MovieInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                    </div>
                </div>
                <div class="row button-row">
                    <div class="col">
                        <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" ValidationGroup="MovieInsertGroup" CommandName="Insert" Text="Insert" CssClass="btn btn-brown btn-sm" />
                        &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-grey btn-sm" />
                    </div>
                </div>
            </InsertItemTemplate>
        </asp:FormView>
    </div>
</asp:Content>
