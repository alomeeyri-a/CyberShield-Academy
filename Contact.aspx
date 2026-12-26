<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="CyberShieldAcademy.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <%-- Internal CSS: contact info panel --%>
    <style>
        .contact-info {
            background: linear-gradient(135deg, #0B1F3A, #12345E);
            color: #fff;
        }
        .contact-info h2 {
            color: #14B8A6;
        }
        .contact-info li {
            margin-bottom: 12px;
        }
        .char-hint {
            font-size: 0.8rem;
            color: #6B7280;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <h1 class="h3 mb-1">Contact Us</h1>
    <p class="text-muted mb-4">Questions, suggestions or a suspicious message you want us to check? Send us your feedback.</p>

    <div class="row g-4">

        <%-- ===== Feedback form ===== --%>
        <div class="col-lg-8">
            <section class="cs-card">

                <%-- Shown after a successful submit --%>
                <asp:Panel ID="pnlSuccess" runat="server" Visible="false" CssClass="alert alert-success">
                    <strong>Thank you!</strong> Your message has been sent. Our team will review it soon.
                </asp:Panel>

                <asp:Panel ID="pnlForm" runat="server">
                    <asp:ValidationSummary ID="vsContact" runat="server" CssClass="alert alert-danger"
                        HeaderText="Please fix the following:" ValidationGroup="Contact" />

                    <div class="row g-3">
                        <%-- Name --%>
                        <div class="col-md-6">
                            <asp:Label runat="server" AssociatedControlID="txtName" CssClass="form-label" Text="Your Name" />
                            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" MaxLength="100" />
                            <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName"
                                ErrorMessage="Name is required." Text="Name is required."
                                CssClass="text-error" Display="Dynamic" ValidationGroup="Contact" />
                        </div>

                        <%-- Email --%>
                        <div class="col-md-6">
                            <asp:Label runat="server" AssociatedControlID="txtEmail" CssClass="form-label" Text="Email" />
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"  MaxLength="100" />
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                                ErrorMessage="Email is required." Text="Email is required."
                                CssClass="text-error" Display="Dynamic" ValidationGroup="Contact" />
                            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                                ValidationExpression="^[\w\.\-]+@[\w\-]+(\.[\w\-]+)+$"
                                ErrorMessage="Please enter a valid email address." Text="Invalid email address."
                                CssClass="text-error" Display="Dynamic" ValidationGroup="Contact" />
                        </div>

                        <%-- Subject --%>
                        <div class="col-12">
                            <asp:Label runat="server" AssociatedControlID="txtSubject" CssClass="form-label" Text="Subject" />
                            <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" MaxLength="150" />
                            <asp:RequiredFieldValidator ID="rfvSubject" runat="server" ControlToValidate="txtSubject"
                                ErrorMessage="Subject is required." Text="Subject is required."
                                CssClass="text-error" Display="Dynamic" ValidationGroup="Contact" />
                        </div>

                        <%-- Message --%>
                        <div class="col-12">
                            <asp:Label runat="server" AssociatedControlID="txtMessage" CssClass="form-label" Text="Message" />
                            <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control"
                                TextMode="MultiLine" Rows="6" MaxLength="1000" />
                            <span class="char-hint">Between 10 and 1000 characters.</span>
                            <asp:RequiredFieldValidator ID="rfvMessage" runat="server" ControlToValidate="txtMessage"
                                ErrorMessage="Message is required." Text="Message is required."
                                CssClass="text-error " Display="Dynamic" ValidationGroup="Contact" />
                            <%-- CustomValidator: message length must be 10-1000 characters --%>
                            <asp:CustomValidator ID="cvMessage" runat="server" ControlToValidate="txtMessage"
                                OnServerValidate="cvMessage_ServerValidate"
                                ErrorMessage="Message must be between 10 and 1000 characters." Text="Must be 10-1000 characters."
                                CssClass="text-error " Display="Dynamic" ValidationGroup="Contact" />
                        </div>
                    </div>

                    <asp:Button ID="btnSend" runat="server" Text="Send Message" CssClass="btn btn-cs mt-3"
                        OnClick="btnSend_Click" ValidationGroup="Contact" />
                </asp:Panel>

                <asp:Button ID="btnAnother" runat="server" Text="Send another message" Visible="false"
                    CssClass="btn btn-outline-secondary" OnClick="btnAnother_Click" CausesValidation="false" />
            </section>
        </div>

        <%-- ===== Contact details (HTML5 <aside>) ===== --%>
        <aside class="col-lg-4">
            <section class="cs-card contact-info h-100">
                <h2 class="h5 mb-3">Get in touch</h2>
                <ul class="list-unstyled mb-4">
                    <li>&#128231; support@cybershield.edu.my</li>
                    <li>&#128205; Asia Pacific University, Kuala Lumpur</li>
                    <li>&#128339; Sunday - Thursday, 9 am - 5 pm</li>
                </ul>
                <%-- Inline CSS example --%>
                <p class="mb-0" style="font-size: 0.9rem; color: #CBD5E1;">
                    Received a suspicious email? Never click its links. Describe it here and we will tell you if it is phishing.
                </p>
            </section>
        </aside>

    </div>
</asp:Content>