<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DataBindingExample.aspx.cs" Inherits="PriceTracker.DataBindingExample" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Data Binding Example</h1>
     <h4>
     <asp:Literal ID="ltConnectionSuccessMessage" runat="server" />
     <asp:Literal ID="ltConnectionFailMessage" runat="server" />
     </h4>
  <!--  <h4>
        <asp:Literal ID="ltError" runat="server" />
    </h4> -->
    <asp:GridView runat="server" ID="gvColors" CssClass="table tbale-striped color-table" AutoGenerateColumns="false" OnRowDeleting="gvColors_RowDeleting" OnRowEditing="gvColors_RowEditing" OnRowUpdating="gvColors_RowUpdating" OnRowCancelingEdit="gvColors_RowCancelingEdit"   >
        <Columns>
            <asp:TemplateField>
                <ItemTemplate>
                    <asp:HiddenField ID="hdnColorId" runat="server" Value="<%#DataBinder.Eval(Container.DataItem,"Id") %>"/>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="ColorName" HeaderText="Name" ReadOnly="true"/>
            <asp:BoundField DataField="HexCode" HeaderText="Hex" />
            <asp:TemplateField>
                <ItemTemplate>
                    <div class="color-swatch">
                        <div class="color-swatch" style='<%# "background-color:" + Eval("HexCode") + ";" %>'> </div>
                    </div>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:CommandField ShowEditButton="true"  />
            <asp:CommandField ShowDeleteButton="true"  />
        </Columns>
    </asp:GridView>
    <div>
        <asp:Button ID="btnAddRow" runat="server" Text="Add New Row" CssClass="btn btn-primary" onClick="btnAddRow_Click" />
    </div>
</asp:Content>
