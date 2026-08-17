<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="gallery.aspx.cs" Inherits="gallery" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fancyapps/ui/dist/fancybox.css" />

    <!-- Fancybox JS -->
    <script src="https://cdn.jsdelivr.net/npm/@fancyapps/ui/dist/fancybox.umd.js"></script>


    <main>
        <!-- BREADCRUMBS SECTION START -->
        <section class="ul-breadcrumb ul-section-spacing">
            <div class="ul-container">
                <h2 class="ul-breadcrumb-title">Gallery</h2>
                <ul class="ul-breadcrumb-nav">
                    <li><a href="Default.aspx">Home</a></li>
                    <li><span class="separator"><i class="flaticon-right"></i></span></li>
                    <li><a href="gallery.aspx">Gallery</a></li>
                </ul>
            </div>
        </section>
        <!-- BREADCRUMBS SECTION END -->


        <!-- BLOG SECTION START -->
        <section class="ul-blogs-2 ul-section-spacing">
            <div class="ul-container wow animate__fadeInUp">
                <div class="row row-cols-md-3 row-cols-2 row-cols-xxs-1 ul-bs-row justify-content-center">



                    <asp:Repeater ID="rptr" runat="server">
                        <ItemTemplate>
                            <div class="col">
                                <div class="ul-blog ul-blog-2">
                                    <div class="ul-blog-img">
                                        <a href='admin/media/gallery/<%#Eval("imagename")%>' data-fancybox="gallery" data-caption="">
                                            <img src='admin/media/gallery/<%#Eval("imagename")%>' class="img-thumbnail img-clickable" alt="Blog Image">
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    <!-- Blog 1 -->






                </div>
            </div>
        </section>


    </main>
    <script>
        // Optional: customize Fancybox if needed
        Fancybox.bind('[data-fancybox="gallery"]', {
            Thumbs: false,
            Toolbar: {
                display: [
                    { id: "counter", position: "center" },
                    "close",
                ],
            },
        });
    </script>
</asp:Content>

