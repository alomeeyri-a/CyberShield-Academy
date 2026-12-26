<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="CyberShieldAcademy.Register" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Internal CSS: used only on the Register page */
        .register-hint { font-size: 0.85rem; color: #6B7280; }
        .register-card legend { font-size: 1rem; font-weight: 600; color: #0B1F3A; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row justify-content-center">
        <div class="col-md-8 col-lg-6">
            <section class="cs-card register-card">
                <h1 class="h3 mb-1">Create an Account</h1>
                <p class="text-muted mb-4">Join CyberShield Academy to enrol in courses and save your quiz results.</p>

                <%-- Shown after a successful registration --%>
                <asp:Panel ID="pnlSuccess" runat="server" Visible="false" CssClass="alert alert-success">
                    <strong>Account created!</strong> You can now
                    <a runat="server" href="~/Login.aspx" class="alert-link">log in</a>.
                </asp:Panel>

                <asp:Panel ID="pnlForm" runat="server">
                    <asp:ValidationSummary ID="vsRegister" runat="server" CssClass="alert alert-danger"
                        HeaderText="Please fix the following:" ValidationGroup="Register" />

                    <fieldset class="mb-3">
                        <legend>Personal details</legend>

                        <%-- Full name --%>
                        <div class="mb-3">
                            <asp:Label runat="server" AssociatedControlID="txtFullName" CssClass="form-label" Text="Full Name" />
                            <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" MaxLength="100" />
                            <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName"
                                ErrorMessage="Full name is required." Text="Full name is required."
                                CssClass="text-error" Display="Dynamic" ValidationGroup="Register" />
                            <asp:RegularExpressionValidator ID="revFullName" runat="server" ControlToValidate="txtFullName"
                                ValidationExpression="^[A-Za-z ]{3,100}$"
                                ErrorMessage="Full name must be 3-100 letters (letters and spaces only)."
                                Text="Letters and spaces only, at least 3 characters."
                                CssClass="text-error" Display="Dynamic" ValidationGroup="Register" />
                        </div>

                        <%-- Email --%>
                        <div class="mb-3">
                            <asp:Label runat="server" AssociatedControlID="txtEmail" CssClass="form-label" Text="Email" />
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" MaxLength="100" />
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                                ErrorMessage="Email is required." Text="Email is required."
                                CssClass="text-error" Display="Dynamic" ValidationGroup="Register" />
                            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                                ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                                ErrorMessage="Please enter a valid email address." Text="Invalid email address."
                                CssClass="text-error" Display="Dynamic" ValidationGroup="Register" />
                            <asp:CustomValidator ID="cvEmail" runat="server" ControlToValidate="txtEmail"
                                OnServerValidate="cvEmail_ServerValidate"
                                ErrorMessage="This email is already registered." Text="This email is already registered."
                                CssClass="text-error" Display="Dynamic" ValidationGroup="Register" />
                        </div>
                    </fieldset>

                    <fieldset class="mb-3">
                        <legend>Login details</legend>

                        <%-- Username --%>
                        <div class="mb-3">
                            <asp:Label runat="server" AssociatedControlID="txtUsername" CssClass="form-label" Text="Username" />
                            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" MaxLength="20" />
                            <span class="register-hint">3-20 characters: letters, numbers or underscore.</span><br />
                            <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername"
                                ErrorMessage="Username is required." Text="Username is required."
                                CssClass="text-error" Display="Dynamic" ValidationGroup="Register" />
                            <asp:RegularExpressionValidator ID="revUsername" runat="server" ControlToValidate="txtUsername"
                                ValidationExpression="^[A-Za-z0-9_]{3,20}$"
                                ErrorMessage="Username must be 3-20 letters, numbers or underscore."
                                Text="3-20 letters, numbers or underscore only."
                                CssClass="text-error" Display="Dynamic" ValidationGroup="Register" />
                            <asp:CustomValidator ID="cvUsername" runat="server" ControlToValidate="txtUsername"
                                OnServerValidate="cvUsername_ServerValidate"
                                ErrorMessage="This username is already taken." Text="This username is already taken."
                                CssClass="text-error" Display="Dynamic" ValidationGroup="Register" />
                        </div>

                        <%-- Password --%>
                        <div class="mb-3">
                            <asp:Label runat="server" AssociatedControlID="txtPassword" CssClass="form-label" Text="Password" />
                            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" MaxLength="50" />
                            <span class="register-hint">At least 8 characters with an uppercase letter, a lowercase letter and a number.</span><br />
                            <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword"
                                ErrorMessage="Password is required." Text="Password is required."
                                CssClass="text-error" Display="Dynamic" ValidationGroup="Register" />
                            <asp:RegularExpressionValidator ID="revPassword" runat="server" ControlToValidate="txtPassword"
                                ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,50}$"
                                ErrorMessage="Password must be at least 8 characters with uppercase, lowercase and a number."
                                Text="Password is not strong enough."
                                CssClass="text-error" Display="Dynamic" ValidationGroup="Register" />
                        </div>

                        <%-- Confirm password --%>
                        <div class="mb-3">
                            <asp:Label runat="server" AssociatedControlID="txtConfirm" CssClass="form-label" Text="Confirm Password" />
                            <asp:TextBox ID="txtConfirm" runat="server" CssClass="form-control" TextMode="Password" MaxLength="50" />
                            <asp:RequiredFieldValidator ID="rfvConfirm" runat="server" ControlToValidate="txtConfirm"
                                ErrorMessage="Please confirm your password." Text="Please confirm your password."
                                CssClass="text-error" Display="Dynamic" ValidationGroup="Register" />
                            <asp:CompareValidator ID="cmpPassword" runat="server" ControlToValidate="txtConfirm"
                                ControlToCompare="txtPassword"
                                ErrorMessage="Passwords do not match." Text="Passwords do not match."
                                CssClass="text-error" Display="Dynamic" ValidationGroup="Register" />
                        </div>
                    </fieldset>

                    <asp:Button ID="btnRegister" runat="server" Text="Create Account" CssClass="btn btn-cs w-100"
                        OnClick="btnRegister_Click" ValidationGroup="Register" />

                    <%-- Inline style example --%>
                    <p class="mt-3 mb-0 text-center" style="font-size: 0.95rem;">
                        Already have an account? <a runat="server" href="~/Login.aspx">Log in</a>
                    </p>
                </asp:Panel>
            </section>
        </div>
    </div>
</asp:Content>