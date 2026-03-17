<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AutoGenerateColumns="False" DataKeyNames="THEATERID" DataSourceID="SqlDataSource1">
            <Columns>
                <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                <asp:BoundField DataField="THEATERID" HeaderText="THEATERID" ReadOnly="True" SortExpression="THEATERID" />
                <asp:BoundField DataField="THEATERNAME" HeaderText="THEATERNAME" SortExpression="THEATERNAME" />
                <asp:BoundField DataField="THEATERCITY" HeaderText="THEATERCITY" SortExpression="THEATERCITY" />
            </Columns>
        </asp:GridView>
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
        <asp:FormView ID="FormView1" runat="server" DataKeyNames="THEATERID" DataSourceID="SqlDataSource1" DefaultMode="Insert">
            <EditItemTemplate>
                THEATERID:
                <asp:Label ID="THEATERIDLabel1" runat="server" Text='<%# Eval("THEATERID") %>' />
                <br />
                THEATERNAME:
                <asp:TextBox ID="THEATERNAMETextBox" runat="server" Text='<%# Bind("THEATERNAME") %>' />
                <br />
                THEATERCITY:
                <asp:TextBox ID="THEATERCITYTextBox" runat="server" Text='<%# Bind("THEATERCITY") %>' />
                <br />
                <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Update" />
                &nbsp;<asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
            </EditItemTemplate>
            <InsertItemTemplate>
                THEATERID:
                <asp:TextBox ID="THEATERIDTextBox" runat="server" Text='<%# Bind("THEATERID") %>' />
                <br />
                THEATERNAME:
                <asp:TextBox ID="THEATERNAMETextBox" runat="server" Text='<%# Bind("THEATERNAME") %>' />
                <br />
                THEATERCITY:
                <asp:TextBox ID="THEATERCITYTextBox" runat="server" Text='<%# Bind("THEATERCITY") %>' />
                <br />
                <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert" />
                &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
            </InsertItemTemplate>
            <ItemTemplate>
                THEATERID:
                <asp:Label ID="THEATERIDLabel" runat="server" Text='<%# Eval("THEATERID") %>' />
                <br />
                THEATERNAME:
                <asp:Label ID="THEATERNAMELabel" runat="server" Text='<%# Bind("THEATERNAME") %>' />
                <br />
                THEATERCITY:
                <asp:Label ID="THEATERCITYLabel" runat="server" Text='<%# Bind("THEATERCITY") %>' />
                <br />
                <asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit" Text="Edit" />
                &nbsp;<asp:LinkButton ID="DeleteButton" runat="server" CausesValidation="False" CommandName="Delete" Text="Delete" />
                &nbsp;<asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="New" />
            </ItemTemplate>
        </asp:FormView>
    </form>
</body>
</html>
