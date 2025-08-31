<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Product.aspx.cs" Inherits="DD_Footwear_Manufacturer.Product" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        body {
                font-family: Arial, sans-serif;
        }
        .table1 {
            border-collapse: collapse;
            width: 80%;
            margin: 0 auto;
        }
        .table2 {
            padding-left: 500px;
        }
        .table1 td {
            padding: 10px;
            border: 1px solid #ccc;
        }
        .lbl1 {
            color: #333;
        }
        .tb1 {
            width: 100%;
            padding: 5px;
        }
        .btn1 {
            background-color: #86A789;
            color: white;
            border: none;
            padding: 10px 20px;
            margin: 5px;
            cursor: pointer;
        }
        .btn1:hover {
            background-color: #0056b3;
        }
        .SM {
            color: #28a745;
        }
        .EM {
            color: #dc3545;
        }
        .table2 {
            width: 80%;
            margin: 20px auto;
        }
        .BF1 {
            font-weight: bold;
        }
        .btn2 {
            background-color: #86A789;
            color: white;
            border: none;
            padding: 5px 10px;
            text-decoration: none;
        }
        .btn2:hover {
            background-color: #138496;
        }
    </style>


</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:HiddenField ID="hfProductId" runat="server" />

            <table class="table1">

                <tr>
                    <td>
                        <asp:Label ID="Label1" runat="server" Text="ProductName" CssClass="lbl1"></asp:Label>
                    </td>
                    <td colspan ="2">
                        <asp:TextBox ID="txtProductName" runat="server" CssClass="tb1"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>
                        <asp:Label ID="Label2" runat="server" Text="ProductColor" CssClass="lbl1"></asp:Label>
                    </td>
                    <td colspan ="2">
                        <asp:TextBox ID="txtProductColor" runat="server" CssClass="tb1"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>
                        <asp:Label ID="Label3" runat="server" Text="ProductPrice" CssClass="lbl1"></asp:Label>
                    </td>
                    <td colspan ="2">
                        <asp:TextBox ID="txtProductPrice" runat="server" CssClass="tb1"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>
                        <asp:Label ID="Label4" runat="server" Text="ProductQuantity" CssClass="lbl1"></asp:Label>
                    </td>
                    <td colspan ="2">
                        <asp:TextBox ID="txtProductQuantity" runat="server" CssClass="tb1"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>
                       
                    </td>
                    <td colspan ="2">
                        <asp:Button ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" CssClass="btn1"/>
                        <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" CssClass="btn1" />
                        <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" CssClass="btn1" />
                    </td>
                </tr>

                <tr>
                    <td>
                       
                    </td>
                    <td colspan ="2">
                        <asp:Label ID="lblSuccessMessage" runat="server" Text="" CssClass="SM"></asp:Label>
                    </td>
                </tr>

                <tr>
                    <td>
                       
                    </td>
                    <td colspan ="2">
                        <asp:Label ID="lblErrorMessage" runat="server" Text="" CssClass="EM"></asp:Label>
                    </td>
                </tr>

            </table>
            <br />

            <div class="table2">
            <asp:GridView ID="gvProduct" runat="server" AutoGenerateColumns="false">

                <Columns>
                    
                    <asp:BoundField DataField="ProductName" HeaderText="ProductName" ItemStyle-CssClass="BF1"/>
                    <asp:BoundField DataField="ProductColor" HeaderText="ProductColor" ItemStyle-CssClass="BF1"/>
                    <asp:BoundField DataField="ProductPrice" HeaderText="ProductPrice" ItemStyle-CssClass="BF1"/>
                    <asp:BoundField DataField="ProductQuantity" HeaderText="ProductQuantity" ItemStyle-CssClass="BF1"/>

                    <asp:TemplateField>
                        <ItemTemplate>
                            <asp:LinkButton ID="lnkView" runat="server" CommandArgument='<%# Eval("ProductId") %>' OnClick="lnk_OnClick" CssClass="btn2">View</asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>

            </asp:GridView>
            </div>



        </div>
    </form>
</body>
</html>