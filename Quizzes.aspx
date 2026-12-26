<%@ Page Title="Quizzes" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Quizzes.aspx.cs" Inherits="CyberShieldAcademy.Quizzes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <%-- Internal CSS: quiz card design --%>
    <style>
        .quiz-card {
            border-top: 5px solid #14B8A6;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .quiz-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.10);
        }
        .quiz-course {
            font-size: 0.8rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: #0F8F82;
            font-weight: 600;
        }
        .quiz-facts li {
            display: inline-block;
            margin-right: 14px;
            font-size: 0.9rem;
            color: #4B5563;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <section class="mb-4">
        <h1 class="h3 mb-1">Self-Assessment Quizzes</h1>
        <p class="text-muted mb-0">Test what you have learned. Your score is calculated instantly and saved to your history.</p>
    </section>

    <%-- Shown only to guests (not logged in) --%>
    <asp:Panel ID="pnlGuestNote" runat="server" CssClass="alert alert-info">
        You can browse all quizzes as a guest.
        <a runat="server" href="~/Login.aspx" class="alert-link">Log in</a> or
        <a runat="server" href="~/Register.aspx" class="alert-link">register</a> to attempt them and save your results.
    </asp:Panel>

    <%-- Filter by course --%>
    <section class="cs-card mb-4">
        <div class="row align-items-end g-3">
            <div class="col-md-6">
                <asp:Label runat="server" AssociatedControlID="ddlCourse" CssClass="form-label" Text="Filter by course" />
                <asp:DropDownList ID="ddlCourse" runat="server" CssClass="form-select"
                    AutoPostBack="true" OnSelectedIndexChanged="ddlCourse_SelectedIndexChanged" />
            </div>
        </div>
    </section>

    <%-- Quiz cards (Repeater = one card per quiz from the database) --%>
    <div class="row g-4">
        <asp:Repeater ID="rptQuizzes" runat="server">
            <ItemTemplate>
                <div class="col-md-6 col-lg-4">
                    <article class="cs-card quiz-card h-100 d-flex flex-column">
                        <span class="quiz-course"><%# Eval("CourseTitle") %></span>
                        <h2 class="h5 mt-1"><%# Eval("Title") %></h2>
                        <p class="text-muted"><%# Eval("Description") %></p>

                        <ul class="list-unstyled quiz-facts mb-3">
                            <li>&#10067; <%# Eval("QuestionCount") %> questions</li>
                            <li>&#9201; <%# Eval("TimeLimitMin") %> min</li>
                            <li>&#127919; Pass: <%# Eval("PassMark") %>%</li>
                        </ul>

                        <div class="mt-auto">
                            <%-- Member: Start button --%>
                            <asp:HyperLink runat="server" CssClass="btn btn-cs w-100"
                                NavigateUrl='<%# "~/Member/TakeQuiz.aspx?id=" + Eval("QuizID") %>'
                                Visible='<%# IsLoggedIn %>' Text="Start Quiz" />

                            <%-- Guest: must log in first --%>
                            <asp:HyperLink runat="server" CssClass="btn btn-outline-secondary w-100"
                                NavigateUrl="~/Login.aspx"
                                Visible='<%# !IsLoggedIn %>' Text="Log in to attempt" />
                        </div>
                    </article>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <%-- Shown when no quiz matches the filter (inline CSS example) --%>
    <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
        <p class="text-center text-muted" style="padding: 40px 0; font-size: 1.1rem;">
            No quizzes are available for this course yet.
        </p>
    </asp:Panel>

</asp:Content>