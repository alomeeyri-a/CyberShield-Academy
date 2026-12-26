<%@ Page Title="Course Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CourseDetails.aspx.cs" Inherits="CyberShieldAcademy.CourseDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .course-header img { width: 100%; max-height: 260px; object-fit: cover; border-radius: 12px; }
        .lesson-item { padding: 12px 16px; border-bottom: 1px solid #e5e5e5; display: flex; justify-content: space-between; align-items: center; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">


    <section>
        <%-- Breadcrumb: Courses > Course --%>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="~/Courses.aspx" runat="server">Courses</a></li>
                <li class="breadcrumb-item active" aria-current="page"><asp:Label ID="lblCrumb" runat="server"></asp:Label></li>
            </ol>
        </nav>

        <asp:Label ID="lblMessage" runat="server" Visible="false" CssClass="alert d-block"></asp:Label>

        <%-- Course info --%>
        <article class="row course-header mb-4">
            <div class="col-md-5">
                <asp:Image ID="imgCourse" runat="server" AlternateText="Course thumbnail" />
            </div>
            <div class="col-md-7">
                <h2><asp:Label ID="lblTitle" runat="server"></asp:Label></h2>
                <p>
                    <asp:Label ID="lblCategory" runat="server" CssClass="badge bg-secondary"></asp:Label>
                    <asp:Label ID="lblLevel" runat="server" CssClass="badge bg-info text-dark"></asp:Label>
                </p>
                <p><asp:Label ID="lblDescription" runat="server"></asp:Label></p>

                <asp:Button ID="btnEnrol" runat="server" Text="Enrol in this course" CssClass="btn btn-cs btn-lg" OnClick="btnEnrol_Click" />
                <asp:Label ID="lblEnrolled" runat="server" Visible="false" CssClass="badge bg-success fs-6"
                    Text="You are enrolled in this course"></asp:Label>
            </div>
        </article>

        <%-- Lessons list (ordered by LessonOrder) --%>
        <article>
            <h4>Lessons</h4>
            <div class="border rounded bg-white">
                <asp:Repeater ID="rptLessons" runat="server">
                    <ItemTemplate>
                        <div class="lesson-item">
                            <span>
                                <strong><%# Eval("LessonOrder") %>.</strong>
                                <a href='<%# "Lesson.aspx?id=" + Eval("LessonID") %>'><%#: Eval("Title") %></a>
                            </span>
                            <%# Convert.ToBoolean(Eval("IsPreview")) ? "<span class='badge bg-success'>Free preview</span>" : "<span class='badge bg-secondary'>Enrolled members</span>" %>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
            <asp:Label ID="lblNoLessons" runat="server" Visible="false" CssClass="text-muted" Text="No lessons added yet."></asp:Label>
        </article>
    </section>

</asp:Content>
