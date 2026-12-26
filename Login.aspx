<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="CyberShieldAcademy.Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row justify-content-center">
        <div class="col-md-6 col-lg-5">
            <section class="cs-card">
                <h1 class="h3 mb-3">Login</h1>

                <%-- Error message from the server (wrong password, inactive account) --%>
                <asp:Label ID="lblMessage" runat="server" CssClass="text-error d-block mb-2" />

                <%-- Shows all validation errors in one box --%>
                <asp:ValidationSummary ID="vsLogin" runat="server" CssClass="alert alert-danger"
                    HeaderText="Please fix the following:" ValidationGroup="Login" />

                <div class="mb-3">
                    <asp:Label runat="server" AssociatedControlID="txtUsername" CssClass="form-label" Text="Username" />
                    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" MaxLength="50" />
                    <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername"
                        ErrorMessage="Username is required." Text="Username is required." CssClass="text-error"
                        Display="Dynamic" ValidationGroup="Login" />
                </div>

                <div class="mb-3">
                    <asp:Label runat="server" AssociatedControlID="txtPassword" CssClass="form-label" Text="Password" />
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" MaxLength="50" />
                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword"
                        ErrorMessage="Password is required." Text="Password is required." CssClass="text-error"
                        Display="Dynamic" ValidationGroup="Login" />
                </div>

                <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn btn-cs w-100"
                    OnClick="btnLogin_Click" ValidationGroup="Login" />

                <p class="mt-3 mb-0 text-center">
                    New here? <a runat="server" href="~/Register.aspx">Create an account</a>
                </p>
            </section>
        </div>
    </div>
</asp:Content>
