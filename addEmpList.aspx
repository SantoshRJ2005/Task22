<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="addEmpList.aspx.cs" Inherits="emp.addEmpList" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        ADD &amp; View Emp list<br />
        <br />
        Name
        <asp:TextBox ID="nameIn" runat="server"></asp:TextBox>
        <br />
        <br />
        Photo
        <asp:TextBox ID="photoIn" runat="server"></asp:TextBox>
        <br />
        <br />
        Email&nbsp;
        <asp:TextBox ID="emailIn" runat="server"></asp:TextBox>
        <br />
        <br />
        Contact
        <asp:TextBox ID="contactIn" runat="server"></asp:TextBox>
        <br />
        <br />
        DOB
        <asp:TextBox ID="dobIn" runat="server" TextMode="Date"></asp:TextBox>
        <br />
        <br />
        Role<asp:DropDownList ID="rolDrop" runat="server" AutoPostBack="True" OnSelectedIndexChanged="rolDrop_SelectedIndexChanged">
        </asp:DropDownList>
        <br />
        <br />
        Dept&nbsp;
        <asp:DropDownList ID="deptDrop" runat="server" AutoPostBack="True" OnSelectedIndexChanged="deptDrop_SelectedIndexChanged">
        </asp:DropDownList>
        <br />
        <br />
        Manager
        <asp:DropDownList ID="managerDrop" runat="server" AutoPostBack="True" OnSelectedIndexChanged="managerDrop_SelectedIndexChanged">
        </asp:DropDownList>
        <br />
        <br />
        Designation
        <asp:DropDownList ID="DesinationDrop" runat="server" AutoPostBack="True" OnSelectedIndexChanged="DesinationDrop_SelectedIndexChanged">
        </asp:DropDownList>
        <br />
        <br />
        Status
        <asp:DropDownList ID="statusDrop" runat="server" AutoPostBack="True" OnSelectedIndexChanged="statusDrop_SelectedIndexChanged">
            <asp:ListItem>Active</asp:ListItem>
            <asp:ListItem>InActive</asp:ListItem>
        </asp:DropDownList>
        <br />
        <br />
        <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Submit" />
    </form>
</body>
</html>
