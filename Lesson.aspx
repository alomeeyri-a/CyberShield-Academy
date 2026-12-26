<%@ Page Title="Lesson" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Lesson.aspx.cs" Inherits="CyberShieldAcademy.Lesson" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .lesson-box figure img { width: 100%; max-height: 380px; object-fit: cover; border-radius: 10px; }
        .lesson-box figcaption { font-size: .85rem; color: #6c757d; text-align: center; margin-top: 6px; }
        .video-wrap { position: relative; padding-bottom: 56.25%; height: 0; margin: 20px 0; }
        .video-wrap iframe, .video-wrap video { position: absolute; top: 0; left: 0; width: 100%; height: 100%; border-radius: 10px; }
        .lesson-text { line-height: 1.8; font-size: 1.05rem; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">


    <section>

        <%-- Breadcrumb: Courses > Course > Lesson --%>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="~/Courses.aspx" runat="server">Courses</a></li>
                <li class="breadcrumb-item"><asp:HyperLink ID="lnkCourse" runat="server"></asp:HyperLink></li>
                <li class="breadcrumb-item active" aria-current="page"><asp:Label ID="lblCrumb" runat="server"></asp:Label></li>
            </ol>
        </nav>

        <%-- Shown when the user is logged in but not enrolled --%>
        <asp:Panel ID="pnlLocked" runat="server" Visible="false" CssClass="alert alert-warning">
            <h5>This lesson is for enrolled members</h5>
            <p>Enrol in the course to watch this lesson.</p>
            <asp:HyperLink ID="lnkEnrol" runat="server" CssClass="btn btn-success">Go to the course page</asp:HyperLink>
        </asp:Panel>

        <%-- Lesson content --%>
        <asp:Panel ID="pnlLesson" runat="server" Visible="false">
            <article class="cs-card lesson-box">
                <h2><asp:Label ID="lblTitle" runat="server"></asp:Label></h2>

                <%-- Image --%>
                <figure id="figLesson" runat="server">
                    <asp:Image ID="imgLesson" runat="server" />
                    <figcaption><asp:Label ID="lblCaption" runat="server"></asp:Label></figcaption>
                </figure>

                <%-- Text --%>
                <div class="lesson-text">
                    <asp:Literal ID="litContent" runat="server"></asp:Literal>
                </div>

                <%-- Video (YouTube iframe or HTML5 video), filled in code-behind --%>
                <asp:Literal ID="litVideo" runat="server"></asp:Literal>

                <%-- Previous / Next --%>
                <div class="d-flex justify-content-between mt-4">
                    <asp:HyperLink ID="lnkPrev" runat="server" CssClass="btn btn-outline-primary">&laquo; Previous lesson</asp:HyperLink>
                    <asp:HyperLink ID="lnkNext" runat="server" CssClass="btn btn-cs">Next lesson &raquo;</asp:HyperLink>
                </div>
            </article>
        </asp:Panel>

    </section>

</asp:Content>
