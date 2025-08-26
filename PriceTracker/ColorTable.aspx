<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ColorTable.aspx.cs" Inherits="PriceTracker.ColorTable" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Color Table</h1>
    <asp:Literal ID="ltConnectionSuccessMessage" runat="server" />
    <asp:Literal ID="ltConnectionFailMessage" runat="server" />
    <h4>
        <asp:Literal ID="ltError" runat="server" />
    </h4>
    <asp:GridView runat="server" ID="gvColors"
        CssClass="table table-striped color-table"
        AutoGenerateColumns="false"
        DataKeyNames="Id"
        OnRowDeleting="gvColors_RowDeleting"
        OnRowEditing="gvColors_RowEditing"
        OnRowUpdating="gvColors_RowUpdating"
        OnRowCancelingEdit="gvColors_RowCancelingEdit">
        <Columns>

            <asp:TemplateField>
                <ItemTemplate>
                    <asp:HiddenField ID="hdnColorId" runat="server" Value='<%# DataBinder.Eval(Container.DataItem,"Id") %>' />
                </ItemTemplate>
            </asp:TemplateField>


            <asp:BoundField DataField="ColorName" HeaderText="Name" />
            <asp:BoundField DataField="HexCode" HeaderText="Hex" />
            <asp:TemplateField HeaderText="Color Swatch">
                <ItemTemplate>
                    <div class="color-swatch" style='<%# "background-color:" + Eval("HexCode") + "; width: 100% !important; height: 20px !important;" %>'>
                        &nbsp;
                    </div>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:CommandField ShowEditButton="true" />
            <asp:CommandField ShowDeleteButton="true" />
        </Columns>

    </asp:GridView>

    <div>
        <asp:Button ID="btnAddRow" runat="server" Text="Add New Row" CssClass="btn btn-primary" OnClick="btnAddRow_Click" />
    </div> 

</asp:Content>
