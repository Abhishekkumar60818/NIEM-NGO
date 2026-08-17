<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="blog.aspx.cs" Inherits="blog" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <script>
        function myFunction() {
            var ElementCssClass = document.getElementById("success-tab").className;
            /* if (ElementCssClass == 'nav-link active') {*/
            $.ajax({
                type: "POST",
                url: "blog.aspx/GetCustomers",
                data: '{searchs:"' + document.getElementById("ContentPlaceHolder1_txtSearch").value + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    var customers = response.d;
                    $("#successDiv").html('');
                    $(customers).each(function () {
                        //$("#successDiv").append(' <div class="col wow animate__fadeInUp "><div class="ul-event s_event"><div class="ul-event-img"><img src="admin/media/resources/' + this.imagename + '" alt="Event Image"></div><div class="ul-event-txt"><h3 class="ul-event-title"><a href="javascript:voide(0)">' + this.title + '</a></h3>' + this.details + '</div></div></div>');
                        $("#successDiv").append('<div class="col"><div class="ul-blog ul-blog-2"><div class="ul-blog-img"><img src="admin/media/blog/' + this.imagename + '" alt="Blog Image"></div><div class="ul-blog-txt"><a href="blog-details.aspx?id=' + this.id + '" class="ul-blog-title">' + this.title + '</a><a href="blog-details.aspx?id=' + this.id + '" class="ul-blog-btn">Read More <span class="icon"><i class="flaticon-next"></i></span></a></div></div></div>');
                    });
                },
                failure: function (response) {
                    alert('error');
                },
                error: function (response) {
                    alert('error');
                }
            });
            $.ajax({
                type: "POST",
                url: "blog.aspx/GetCustomers1",
                data: '{searchs:"' + document.getElementById("ContentPlaceHolder1_txtSearch").value + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    var customers = response.d;
                    $("#caseDiv").html('');
                    $(customers).each(function () {
                        //$("#successDiv").append(' <div class="col wow animate__fadeInUp "><div class="ul-event s_event"><div class="ul-event-img"><img src="admin/media/resources/' + this.imagename + '" alt="Event Image"></div><div class="ul-event-txt"><h3 class="ul-event-title"><a href="javascript:voide(0)">' + this.title + '</a></h3>' + this.details + '</div></div></div>');
                        $("#caseDiv").append('<div class="col"><div class="ul-blog ul-blog-2"><div class="ul-blog-img"><img src="admin/media/blog/' + this.imagename + '" alt="Blog Image"></div><div class="ul-blog-txt"><a href="blog-details.aspx?id=' + this.id + '" class="ul-blog-title">' + this.title + '</a><a href="blog-details.aspx?id=' + this.id + '" class="ul-blog-btn">Read More <span class="icon"><i class="flaticon-next"></i></span></a></div></div></div>');
                    });
                },
                failure: function (response) {
                    alert('error');
                },
                error: function (response) {
                    alert('error');
                }
            });
            $.ajax({
                type: "POST",
                url: "blog.aspx/GetBlogAll",
                data: '{searchs:"' + document.getElementById("ContentPlaceHolder1_txtSearch").value + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    var customers = response.d;
                    $("#NiemInsightsDiv").html('');
                    $(customers).each(function () {
                        //$("#successDiv").append(' <div class="col wow animate__fadeInUp "><div class="ul-event s_event"><div class="ul-event-img"><img src="admin/media/resources/' + this.imagename + '" alt="Event Image"></div><div class="ul-event-txt"><h3 class="ul-event-title"><a href="javascript:voide(0)">' + this.title + '</a></h3>' + this.details + '</div></div></div>');
                        $("#NiemInsightsDiv").append('<div class="col"><div class="ul-blog ul-blog-2"><div class="ul-blog-img"><img src="admin/media/blog/' + this.imagename + '" alt="Blog Image"></div><div class="ul-blog-txt"><a href="blog-details.aspx?id=' + this.id + '" class="ul-blog-title">' + this.title + '</a><a href="blog-details.aspx?id=' + this.id + '" class="ul-blog-btn">Read More <span class="icon"><i class="flaticon-next"></i></span></a></div></div></div>');
                    });
                },
                failure: function (response) {
                    alert('error');
                },
                error: function (response) {
                    alert('error');
                }
            });
            //}
            //else {
            //    alert('no');
            //}

        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <style>
        .s_event {
            box-shadow: rgba(0, 0, 0, 0.16) 0px 1px 4px;
        }

        .dd_cls {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
        }
    </style>

    <main>
        <!-- BREADCRUMBS SECTION START -->
        <section class="ul-breadcrumb ul-section-spacing">
            <div class="ul-container">
                <h2 class="ul-breadcrumb-title">Blogs</h2>
                <ul class="ul-breadcrumb-nav">
                    <li><a href="Default.aspx">Home</a></li>
                    <li><span class="separator"><i class="flaticon-right"></i></span></li>
                    <li><a href="">Blogs</a></li>
                </ul>
            </div>
        </section>

        <asp:ScriptManager ID="scrpt" runat="server">
        </asp:ScriptManager>

        <!-- Search Section -->
        <asp:UpdatePanel ID="updt" runat="server">
            <ContentTemplate>
                <!-- Search Section -->
                <div class="search-section d-flex justify-content-center align-items-center py-5">
                    <div class="search-box p-4 shadow-lg rounded-4 bg-glass w-100" style="max-width: 900px;">

                        <div class="row g-3 align-items-center">
                            <!-- Search Field -->
                            <div class="col-md-12">
                                <div class="input-group">
                                    <span class="input-group-text bg-white border-0"><i class="flaticon-search"></i></span>
                                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control border-0 shadow-none" onkeyup="myFunction()" placeholder="What are you looking for?"></asp:TextBox>
                                    <div style="display: none">
                                        <asp:Button ID="btnsearch" runat="server" OnClick="btnsearch_Click" />
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>

                <!-- Glass Effect Style -->
                <style>
                    .search-section {
                        background: linear-gradient(135deg, #a2d4ec, #ffffff);
                        min-height: 300px;
                    }

                    .bg-glass {
                        background: rgba(255, 255, 255, 0.25);
                        backdrop-filter: blur(12px);
                        -webkit-backdrop-filter: blur(12px);
                        border: 1px solid rgba(255, 255, 255, 0.3);
                    }

                    .input-group input::placeholder {
                        color: #888;
                        font-style: italic;
                    }

                    .dropdown-menu {
                        max-height: 250px;
                        overflow-y: auto;
                    }
                </style>






                <section class="ul-blogs-2 ul-section-spacing">
                    <div class="ul-container wow animate__fadeInUp">
                        <div class="ul-section-heading">
                            <div class="left">
                                <span class="ul-section-sub-title">Latest Blog </span>
                                <h2 class="ul-section-title">Read Our Latest News</h2>
                            </div>
                        </div>

                        <!-- Bootstrap Tabs -->
                        <ul class="nav nav-tabs mb-4" id="blogTabs" role="tablist">
                            <li class="nav-item" role="presentation">
                                <button class="nav-link active" id="success-tab" data-bs-toggle="tab" data-bs-target="#success" type="button" role="tab">Success Stories</button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="case-tab" data-bs-toggle="tab" data-bs-target="#case" type="button" role="tab">Case Studies</button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="Niem-tab" data-bs-toggle="tab" data-bs-target="#NIEMINSIGHT" type="button" role="tab">NIEM Insights</button>
                            </li>
                        </ul>

                        <!-- Tab Content -->
                        <div class="tab-content" id="blogTabsContent">

                            <!-- Success Stories -->
                            <div class="tab-pane fade show active" id="success" role="tabpanel" aria-labelledby="success-tab">
                                <div class="row row-cols-md-3 row-cols-2 row-cols-xxs-1 ul-bs-row justify-content-center" id="successDiv">
                                    <!-- Blog 1 -->
                                    <asp:Repeater ID="rptrSuccess" runat="server">
                                        <ItemTemplate>
                                            <div class="col">
                                                <div class="ul-blog ul-blog-2">
                                                    <div class="ul-blog-img">
                                                        <img src='admin/media/blog/<%#Eval("imagename")%>' alt="Blog Image">
                                                    </div>
                                                    <div class="ul-blog-txt">
                                                        <a href='blog-details.aspx?id=<%#Eval("id") %>' class="ul-blog-title"><%#Eval("title").ToString().Length < 32 ?Eval("title"):Eval("title").ToString().Substring(0,29)+"..."%></a>
                                                        <a href='blog-details.aspx?id=<%#Eval("id") %>' class="ul-blog-btn">Read More <span class="icon"><i class="flaticon-next"></i></span></a>
                                                    </div>
                                                </div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>
                            </div>
                            <!-- Case Studies -->
                            <div class="tab-pane fade" id="case" role="tabpanel" aria-labelledby="case-tab">
                                <div class="row row-cols-md-3 row-cols-2 row-cols-xxs-1 ul-bs-row justify-content-center" id="caseDiv">
                                    <!-- Blog 3 -->
                                    <asp:Repeater ID="rptrCase" runat="server">
                                        <ItemTemplate>
                                            <div class="col">
                                                <div class="ul-blog ul-blog-2">
                                                    <div class="ul-blog-img">
                                                        <img src='admin/media/blog/<%#Eval("imagename")%>' alt="Blog Image">
                                                    </div>
                                                    <div class="ul-blog-txt">
                                                        <a href='blog-details.aspx?id=<%#Eval("id") %>' class="ul-blog-title"><%#Eval("title").ToString().Length < 32 ?Eval("title"):Eval("title").ToString().Substring(0,29)+"..."%></a>
                                                        <a href='blog-details.aspx?id=<%#Eval("id") %>' class="ul-blog-btn">Read More <span class="icon"><i class="flaticon-next"></i></span></a>
                                                    </div>
                                                </div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>
                            </div>
                            <!-- Insights -->
                            <div class="tab-pane fade show" id="NIEMINSIGHT" role="tabpanel" aria-labelledby="Niem-tab">
                                <div class="row row-cols-md-3 row-cols-2 row-cols-xxs-1 ul-bs-row justify-content-center" id="NiemInsightsDiv">
                                    <!-- Blog 1 -->
                                    <asp:Repeater ID="rptrInsights" runat="server">
                                        <ItemTemplate>
                                            <div class="col">
                                                <div class="ul-blog ul-blog-2">
                                                    <div class="ul-blog-img">
                                                        <img src='admin/media/blog/<%#Eval("imagename")%>' alt="Blog Image">
                                                    </div>
                                                    <div class="ul-blog-txt">
                                                        <a href='blog-details.aspx?id=<%#Eval("id") %>' class="ul-blog-title"><%#Eval("title").ToString().Length < 32 ?Eval("title"):Eval("title").ToString().Substring(0,29)+"..."%></a>
                                                        <a href='blog-details.aspx?id=<%#Eval("id") %>' class="ul-blog-btn">Read More <span class="icon"><i class="flaticon-next"></i></span></a>
                                                    </div>
                                                </div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
            </ContentTemplate>
        </asp:UpdatePanel>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>
