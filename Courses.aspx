<%@ Page Title="Courses" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Courses.aspx.cs" Inherits="CyberShieldAcademy.Courses" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .course-card { transition: transform .15s; height: 100%; overflow: hidden; }
        .course-card:hover { transform: translateY(-4px); }
        .course-card img { width: 100%; height: 160px; object-fit: cover; border-radius: 12px 12px 0 0; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <section>
        <%-- Breadcrumb --%>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="~/Default.aspx" runat="server">Home</a></li>
                <li class="breadcrumb-item active" aria-current="page">Courses</li>
            </ol>
        </nav>

        <h2 style="margin-bottom: 20px;">Browse Courses</h2>

        <%-- Search box + category filter --%>
        <div class="row g-2 mb-4">
            <div class="col-md-6">
                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search courses..." MaxLength="100"></asp:TextBox>
            </div>
            <div class="col-md-4">
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select"></asp:DropDownList>
            </div>
            <div class="col-md-2">
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-cs w-100" OnClick="btnSearch_Click" />
            </div>
        </div>

        <asp:Label ID="lblEmpty" runat="server" Visible="false" CssClass="alert alert-info d-block"
            Text="No courses match your search."></asp:Label>

        <%-- Course cards --%>
        <div class="row g-4">
            <asp:Repeater ID="rptCourses" runat="server">
                <ItemTemplate>
                    <div class="col-md-4">
                        <article class="cs-card course-card p-0">
                            <img src='<%# ResolveUrl(Thumb(Eval("ThumbnailUrl"))) %>' alt='<%#: Eval("Title") %>' />
                            <div class="p-3">
                                <span class="badge bg-secondary"><%#: Eval("Category") %></span>
                                <span class="badge bg-info text-dark"><%#: Eval("Level") %></span>
                                <h5 class="card-title mt-2"><%#: Eval("Title") %></h5>
                                <p class="card-text"><%#: ShortText(Eval("Description")) %></p>
                            </div>
                            <div class="px-3 pb-3">
                                <a href='<%# "CourseDetails.aspx?id=" + Eval("CourseID") %>' class="btn btn-cs w-100">View Course</a>
                            </div>
                        </article>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>

</asp:Content>