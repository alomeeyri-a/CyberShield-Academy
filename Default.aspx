<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="CyberShieldAcademy.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Internal CSS: used only on the home page */
        .course-card { transition: transform 0.2s; }
        .course-card:hover { transform: translateY(-4px); }
        .course-thumb { width: 100%; height: 150px; object-fit: cover; border-radius: 10px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Hero banner -->
    <section class="cs-hero mb-5">
        <h1 class="fw-bold">Learn to stay safe online</h1>
        <p class="lead mb-4">Short lessons, videos and self-assessment quizzes on phishing, passwords and safe browsing.</p>
        <a class="btn btn-cs btn-lg me-2" runat="server" href="~/Courses.aspx">Browse Courses</a>
        <a class="btn btn-outline-light btn-lg" runat="server" href="~/Quizzes.aspx">Test Yourself</a>
    </section>

    <!-- Courses loaded from the database -->
    <section>
        <h2 class="h4 mb-3">Our Courses</h2>
        <div class="row g-4">
            <asp:Repeater ID="rptCourses" runat="server">
                <ItemTemplate>
                    <div class="col-md-4">
                        <article class="cs-card h-100 course-card">
                            <%-- Course thumbnail (falls back to a default image if none is set) --%>
                            <img class="course-thumb mb-3" src='<%# GetThumbnail(Eval("ThumbnailUrl")) %>' alt='<%#: Eval("Title") %>' />
                            <%-- Inline style example --%>
                            <span class="badge mb-2" style="background-color: #14B8A6;"><%#: Eval("Category") %></span>
                            <h3 class="h5"><%#: Eval("Title") %></h3>
                            <p class="text-muted"><%#: Eval("Description") %></p>
                            <a class="btn btn-cs btn-sm" href='<%# ResolveUrl("~/CourseDetails.aspx?id=" + Eval("CourseID")) %>'>View course</a>
                        </article>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>

</asp:Content>