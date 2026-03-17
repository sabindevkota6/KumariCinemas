<%@ Page Title="User Details - KumariCinemas" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UserDetails.aspx.cs" Inherits="Sabin_DAWD.UserDetails" %>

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
            width: 140px;
            padding: 4px 6px;
            font-size: 12px;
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
    <h2 class="page-title">User Details</h2>
    <p class="page-subtitle">You can view, edit and add user details from this page.</p>
    <hr style="border-top: 2px solid #A48374;" />

    <!-- User Details Table -->
    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AutoGenerateColumns="False" DataKeyNames="USERID" DataSourceID="SqlDataSource1" CssClass="table table-bordered" UseAccessibleHeader="True" OnRowDataBound="GridView1_RowDataBound" OnRowDeleted="GridView1_RowDeleted">
        <HeaderStyle CssClass="" BackColor="#A48374" ForeColor="White" Font-Bold="True" />
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ValidationGroup="UserUpdateGroup" />
            <asp:BoundField DataField="USERID" HeaderText="USERID" ReadOnly="True" SortExpression="USERID" />
            <asp:TemplateField HeaderText="USERNAME" SortExpression="USERNAME">
                <ItemTemplate>
                    <%# Eval("USERNAME") %>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="USERNAMETextBox" runat="server" Text='<%# Bind("USERNAME") %>' CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="USERNAMETextBox" ErrorMessage="* User Name is required" ForeColor="Red" ValidationGroup="UserUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="USERADDRESS" SortExpression="USERADDRESS">
                <ItemTemplate>
                    <%# Eval("USERADDRESS") %>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="USERADDRESSTextBox" runat="server" Text='<%# Bind("USERADDRESS") %>' CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="USERADDRESSTextBox" ErrorMessage="* User Address is required" ForeColor="Red" ValidationGroup="UserUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="USEREMAIL" SortExpression="USEREMAIL">
                <ItemTemplate>
                    <%# Eval("USEREMAIL") %>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="USEREMAILTextBox" runat="server" Text='<%# Bind("USEREMAIL") %>' CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="USEREMAILTextBox" ErrorMessage="* Email is required" ForeColor="Red" ValidationGroup="UserUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="USEREMAILTextBox" ErrorMessage="* Invalid email format" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ValidationGroup="UserUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RegularExpressionValidator>
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="USERPHONE" SortExpression="USERPHONE">
                <ItemTemplate>
                    <%# Eval("USERPHONE") %>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="USERPHONETextBox" runat="server" Text='<%# Bind("USERPHONE") %>' CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="USERPHONETextBox" ErrorMessage="* User Phone is required" ForeColor="Red" ValidationGroup="UserUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="USERPHONETextBox" ErrorMessage="*Invalid phone number." ForeColor="Red" ValidationExpression="^[0-9\-\+]{9,15}$" ValidationGroup="UserUpdateGroup" Display="Dynamic" CssClass="field-error"></asp:RegularExpressionValidator>
                </EditItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
    <asp:Panel ID="pnlError" runat="server" CssClass="error-banner" Visible="false" EnableViewState="false">
        <asp:Label ID="lblErrorMessage" runat="server"></asp:Label>
    </asp:Panel>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;User&quot; WHERE &quot;USERID&quot; = :USERID" InsertCommand="INSERT INTO &quot;User&quot; (&quot;USERID&quot;, &quot;USERNAME&quot;, &quot;USERADDRESS&quot;, &quot;USEREMAIL&quot;, &quot;USERPHONE&quot;) VALUES (:USERID, :USERNAME, :USERADDRESS, :USEREMAIL, :USERPHONE)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT * FROM &quot;User&quot; ORDER BY &quot;USERID&quot;" UpdateCommand="UPDATE &quot;User&quot; SET &quot;USERNAME&quot; = :USERNAME, &quot;USERADDRESS&quot; = :USERADDRESS, &quot;USEREMAIL&quot; = :USEREMAIL, &quot;USERPHONE&quot; = :USERPHONE WHERE &quot;USERID&quot; = :USERID">
        <DeleteParameters>
            <asp:Parameter Name="USERID" Type="Decimal" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="USERID" Type="Decimal" />
            <asp:Parameter Name="USERNAME" Type="String" />
            <asp:Parameter Name="USERADDRESS" Type="String" />
            <asp:Parameter Name="USEREMAIL" Type="String" />
            <asp:Parameter Name="USERPHONE" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="USERNAME" Type="String" />
            <asp:Parameter Name="USERADDRESS" Type="String" />
            <asp:Parameter Name="USEREMAIL" Type="String" />
            <asp:Parameter Name="USERPHONE" Type="String" />
            <asp:Parameter Name="USERID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>

    <!-- Add New Details Form -->
    <hr style="border-top: 2px solid #A48374;" />
    <h2 class="page-title">Add New Details</h2>
    <p class="page-subtitle">You can insert new user details from this form.</p>

    <div class="form-container">
        <asp:FormView ID="FormView1" runat="server" DataKeyNames="USERID" DataSourceID="SqlDataSource1" DefaultMode="Insert" OnItemInserted="FormView1_ItemInserted">
            <InsertItemTemplate>
                <div class="row">
                    <div class="col">
                        <label>USERID:</label>
                        <asp:TextBox ID="USERIDTextBox" runat="server" Text='<%# Bind("USERID") %>' CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="USERIDTextBox" ErrorMessage="* User ID is required" ForeColor="Red" ValidationGroup="UserInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToValidate="USERIDTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="User ID must be a number." ForeColor="Red" ValidationGroup="UserInsertGroup" Display="Dynamic" CssClass="field-error"></asp:CompareValidator>
                        <asp:RangeValidator ID="RangeValidatorUserID" runat="server" ControlToValidate="USERIDTextBox" MinimumValue="1" MaximumValue="2147483647" Type="Integer" ErrorMessage="* User ID must be a positive number" ForeColor="Red" ValidationGroup="UserInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RangeValidator>
                    </div>
                    <div class="col">
                        <label>USERNAME:</label>
                        <asp:TextBox ID="USERNAMETextBox" runat="server" Text='<%# Bind("USERNAME") %>' CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="USERNAMETextBox" ErrorMessage="* User Name is required" ForeColor="Red" ValidationGroup="UserInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                    </div>
                    <div class="col">
                        <label>USERADDRESS:</label>
                        <asp:TextBox ID="USERADDRESSTextBox" runat="server" Text='<%# Bind("USERADDRESS") %>' CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="USERADDRESSTextBox" ErrorMessage="* User Address is required" ForeColor="Red" ValidationGroup="UserInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                    </div>
                    <div class="col">
                        <label>USEREMAIL:</label>
                        <asp:TextBox ID="USEREMAILTextBox" runat="server" Text='<%# Bind("USEREMAIL") %>' CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="USEREMAILTextBox" ErrorMessage="* Email is required" ForeColor="Red" ValidationGroup="UserInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="USEREMAILTextBox" ErrorMessage="* Invalid email format" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ValidationGroup="UserInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RegularExpressionValidator>
                    </div>
                    <div class="col">
                        <label>USERPHONE:</label>
                        <asp:TextBox ID="USERPHONETextBox" runat="server" Text='<%# Bind("USERPHONE") %>' CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="USERPHONETextBox" ErrorMessage="* User Phone is required" ForeColor="Red" ValidationGroup="UserInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="USERPHONETextBox" ErrorMessage="*Invalid phone number." ForeColor="Red" ValidationExpression="^[0-9\-\+]{9,15}$" ValidationGroup="UserInsertGroup" Display="Dynamic" CssClass="field-error"></asp:RegularExpressionValidator>
                    </div>
                </div>
                <div class="row button-row">
                    <div class="col">
                        <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" ValidationGroup="UserInsertGroup" CommandName="Insert" Text="Insert" CssClass="btn btn-brown btn-sm" />
                        &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-grey btn-sm" />
                    </div>
                </div>
            </InsertItemTemplate>
        </asp:FormView>
    </div>
</asp:Content>
