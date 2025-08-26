<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ProjectCalculation.aspx.cs" Inherits="PriceTracker.ProjectCalculation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Get a Quote For Your Custom Project</h1>
    <p>Base Price : <asp:Literal ID="ltBasePrice" runat="server" /></p>
    <p>We primarily serve the western half of the United States. East of Colorado we charge a flat state fee of $49.99. West Coast artes are less. </p>
    <div class="form-group">
        <label>Your State</label>
        <asp:DropDownList ID="ddlState" CssClass="form-control" runat="server" OnSelectedIndexChanged="DdlStates_SelectedIndexChanged" AutoPostBack="true">
            <asp:ListItem Value=""> Select Your State</asp:ListItem>
            <asp:ListItem Value="AL">Alabama</asp:ListItem>
            <asp:ListItem Value="AK">Alaska</asp:ListItem>
            <asp:ListItem Value="AZ">Arizona</asp:ListItem>
            <asp:ListItem Value="AR">Arkansas</asp:ListItem>
            <asp:ListItem Value="CA">California</asp:ListItem>
            <asp:ListItem Value="CO">Colorado</asp:ListItem>
        </asp:DropDownList>
    </div>
    <div class="jumbotron">
        <h3>Your Custom Price: 
            <asp:Literal ID="ltCustomPrice" runat="server" Text="(select your)" />
        </h3>
    </div>
</asp:Content>
