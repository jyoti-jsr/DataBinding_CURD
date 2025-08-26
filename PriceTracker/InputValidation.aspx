<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="InputValidation.aspx.cs" Inherits="PriceTracker.InputValidation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h3>Your contact page.</h3>
    <address>
        One Microsoft Way<br />
        Redmond, WA 98052-6399<br />
        <abbr title="Phone">P:</abbr>
        425.555.0100
    </address>
    <div>
        <asp:Label ID="Name" runat="server" Text="Name"></asp:Label>
        <asp:TextBox ID="nameText" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator runat="server" ID="rfvName" ControlToValidate="nameText" ErrorMessage="Name field is required" />
    </div>
    <div>
        <asp:Label ID="Age" runat="server" Text="Age"></asp:Label>
        <asp:TextBox ID="ageText" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator runat="server" ID="rfvAge" ControlToValidate="ageText" ErrorMessage="Age is required field" />

    </div>
    <div>
        <asp:Label ID="Email" runat="server" Text="Email"></asp:Label>
        <asp:TextBox ID="emailText" runat="server"></asp:TextBox>
        <asp:RegularExpressionValidator runat="server" ID="rfvEmail" ControlToValidate="emailText" ErrorMessage="Valid email address is required" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic" />
        <asp:RequiredFieldValidator runat="server" ID="rfvEmai2" ControlToValidate="emailText" ErrorMessage="Email filed is required" Display="Dynamic" />
    </div>

    <div>
        <asp:Label ID="FabColor" runat="server" Text="Your Favorite Color :"></asp:Label>
        <asp:DropDownList ID="FabColorList" runat="server">
            <asp:ListItem Text="Please Choose a Color" Value=""></asp:ListItem>
            <asp:ListItem Text="Blue" Value="Blue"></asp:ListItem>
            <asp:ListItem Text="Red" Value="Red"></asp:ListItem>
            <asp:ListItem Text="Yellow" Value="Yellow"></asp:ListItem>
            <asp:ListItem Text="Green" Value="Green"></asp:ListItem>
            <asp:ListItem Text="Pink" Value="Pink"></asp:ListItem>
            <asp:ListItem Text="Teal" Value="Teal"></asp:ListItem>
        </asp:DropDownList>
        <asp:RequiredFieldValidator runat="server" ID="rfvColor" ControlToValidate="FabColorList" ErrorMessage="Color field is required" />
    </div>
    <div>
        <asp:Button ID="btnSubmit" Text="Submit Info" runat="server" OnClick="btnSubmit_click" />
    </div>

    <div class="message">
        <asp:Literal ID="ItMessage" runat="server"></asp:Literal>
    </div>
</asp:Content>
