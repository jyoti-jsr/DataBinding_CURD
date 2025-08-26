<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PageLifeCycleMethods.aspx.cs" Inherits="PriceTracker.PageLifeCycleMethods" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Page Life Cycle Methods</h2>
    <p>
        <asp:Label ID="lblInit" runat="server" />
    </p>
    <p>
        <asp:Label ID="lblPageLoad" runat="server" />
    </p>
    <p>
        <asp:Label ID="lblPostBack" runat="server" />
    </p>
    <p>
        <asp:Label ID="lblButtonEvent" runat="server" />
    </p>
    <asp:Button ID="btnSubmit" runat="server" Text="Click Me" OnClick="BtnSubmit_Click" CssClass="btn btn-primary" />
</asp:Content>
