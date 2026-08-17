<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="blog-details.aspx.cs" Inherits="blog_details" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <main>
        <!-- BREADCRUMBS SECTION START -->
        <section class="ul-breadcrumb ul-section-spacing">
            <div class="ul-container">
                <h2 class="ul-breadcrumb-title">Blog Details
                </h2>
                <ul class="ul-breadcrumb-nav">
                    <li><a href="Default.aspx">Home</a></li>
                    <li><span class="separator"><i class="flaticon-right"></i></span></li>
                    <li><a href="">Blog Details
                    </a></li>
                </ul>
            </div>
        </section>
        <!-- BREADCRUMBS SECTION END -->
        <!-- BLOG SECTION START -->
        <div class="ul-section-spacing">
            <div class="ul-container">
                <div class="row ul-bs-row gy-5 flex-column-reverse flex-md-row">
                    <!-- sidebar -->
                    <div class="col-lg-4 col-md-5 mt-5">
                        <div class="ul-inner-sidebar">
                            <!-- single widget / Recent Posts -->
                            <div class="ul-inner-sidebar-widget posts">
                                <h3 class="ul-inner-sidebar-widget-title">Recent Posts</h3>
                                <div class="ul-inner-sidebar-widget-content">
                                    <div class="ul-inner-sidebar-posts">
                                        <!-- single post -->


                                        <asp:Repeater ID="rptrRecent" runat="server">
                                            <ItemTemplate>
                                                <div class="ul-inner-sidebar-post">
                                                    <div class="img">
                                                        <img src='admin/media/blog/<%#Eval("imagename")%>' alt='<%#Eval("title") %>'>
                                                    </div>

                                                    <div class="txt">
                                                        <h4 class="title"><a href='blog-details.aspx?id=<%#Eval("id") %>'><%#Eval("title") %></a></h4>
                                                        <span class="date"><span><%#Eval("dates") %></span></span>
                                                    </div>
                                                </div>
                                            </ItemTemplate>
                                        </asp:Repeater>

                                        <%--<!-- single post -->
                                        <div class="ul-inner-sidebar-post">
                                            <div class="img">
                                                <img src="https://www.niem.ngo/assets/photo/blogs/featured/blogs_featured_4995_1689241763.jpg" alt="Post Image">
                                            </div>

                                            <div class="txt">
                                                <h4 class="title"><a href="blog-details.html">From Dreamers to Doers: Real Stories of </a></h4>
                                                <span class="date"><span>May 12, 2025</span></span>
                                            </div>
                                        </div>
                                        <!-- single post -->
                                        <div class="ul-inner-sidebar-post">
                                            <div class="img">
                                                <img src="https://www.niem.ngo/assets/photo/blogs/featured/blogs_featured_8923_1689241687.jpg" alt="Post Image">
                                            </div>

                                            <div class="txt">
                                                <h4 class="title"><a href="blog-details.html">TResilient Rajasthan Startups: Triumph After Setbacks</a></h4>
                                                <span class="date"><span>May 12, 2025</span></span>
                                            </div>
                                        </div>--%>
                                    </div>
                                </div>
                            </div>


                        </div>
                    </div>




                    <!-- left/blog details -->
                    <div class="col-lg-8 col-md-7">
                        <div class="ul-blog-details ul-blog-inner mb-0">
                            <asp:Repeater ID="rptr" runat="server">
                                <ItemTemplate>
                                    <div class="ul-blog-2 ul-blog-inner">
                                        <div class="ul-blog-img">
                                            <img src='admin/media/blog/<%#Eval("imagename")%>' alt='<%#Eval("title") %>'>
                                        </div>
                                        <div class="ul-blog-txt">

                                            <h2 class="ul-blog-title"><%#Eval("title") %></h2>
                                            <div class="ul-donation-details-summary-txt ul-blog-details-txt">
                                                <%#Eval("details") %>
                                            </div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>


                            <!-- actions -->

                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- BLOG SECTION END -->







    </main>
</asp:Content>

