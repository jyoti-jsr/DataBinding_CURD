<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ValidationExample.aspx.cs" Inherits="PriceTracker.ValidationExample" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Validation Example</h1>
    <div class="form-group">
        <div class="form-text">
            *Fields marked with an asterisk are required.
        </div>
    </div>
    <p class="bg-primary">
        <asp:Literal ID="ltMessage" runat="server" />
        <asp:ValidationSummary ID="valSummaryForm" runat="server" CssClass="bg-error" ValidationGroup="valForm" DisplayMode="BulletList" HeaderText="Please fix the following errors" Visible="false" />
    </p>
    <div class="form-group">
        <asp:Label for="txtNickName" runat="server" Text="Nick Name" />
        <asp:TextBox runat="server" ID="txtNickName" CssClass="form-control" />
    </div>
    <div class="form-group">
        <asp:Label for="txtAge" runat="server" Text="*Your age" />
        <asp:TextBox ID="txtAge" runat="server" CssClass="form-control" />
        <asp:RequiredFieldValidator ID="rfvAge" runat="server" ControlToValidate="txtAge" ValidationGroup="valForm" ErrorMessage="*Age is required field" />
        <asp:RangeValidator ID="rvAge" runat="server" ControlToValidate="txtAge" ValidationGroup="valForm" Type="Integer" MinimumValue="18" MaximumValue="100" ErrorMessage="*I find it hard to believe that is yout age, Please enter your real age" Display="Dynamic" CssClass="bg-error" />
    </div>
    <div class="form-group">
        <asp:Label for="txtPrice" runat="server" Text="*Name a price(in USD)"/>
        <asp:TextBox ID="txtPrice" CssClass="form-control" runat="server" /> 
        <asp:RequiredFieldValidator ID="rfvPrice" runat="server" ControlToValidate="txtPrice" ValidationGroup="valForm" ErrorMessage="*Price is arequired" Display="Dynamic"/>
        <asp:CompareValidator ID="cvPrice" runat="server" ControlToValidate="txtPrice" ValidationGroup="valForm" Operator="DataTypeCheck" Type="Currency" ErrorMessage="Please enter a valid price" Display="Dynamic" />
    </div>
    <div class="form-group">
        <label for="txtFullName">*Your Full Name</label>
        <asp:TextBox ID="txtFullName" CssClass="form-control" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName" ErrorMessage="*Full Name field is required" CssClass="bg-error" ValidationGroup="valForm" Display="Dynamic" />
    </div>
    <div class="form-group">
        <asp:Button ID="btnSubmit" runat="server" ValidationGroup="valForm" CssClass="btn btn-success" Text="Submit" OnClick="btnSubmit_Click" />
    </div>

</asp:Content>
