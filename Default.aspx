<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        @media only screen and (max-width: 600px) {
            .dds {
                font-size: 9px;
            }

            .headt {
                font-size: 24px;
            }
        }

        @media only screen and (max-width: 400px) {
            .dds {
                font-size: 10.8px;
            }

            .headt {
                font-size: 23px;
            }
        }

        @media only screen and (max-width: 380px) {
            .dds {
                font-size: 12px;
            }

            .headt {
                font-size: 23px;
            }
        }


        @media only screen and (max-width: 350px) {
            .dds {
                font-size: 10px;
            }

            .headt {
                font-size: 21px;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <main>



        <!-- BANNER SECTION START -->
        <!-- BANNER SECTION START -->
        <section class="ul-banner ul-banner-2">
            <div class="ul-banner-2-slider swiper">
                <div class="swiper-wrapper">
                    <!-- Slider 1 -->
                    <asp:Repeater ID="rptrSlider" runat="server">
                        <ItemTemplate>


                            <div class="swiper-slide">
                                <div class="ul-banner-2-slide">
                                    <img src='admin/media/slider/<%#Eval("imagename")%>' alt='<%#Eval("heading") %>' class="ul-banner-2-slide-bg-img">
                                    <div class="row gy-4 align-items-center">
                                        <div class="col-md-7">
                                            <div class="ul-banner-txt">
                                                <div class="wow animate__fadeInUp">
                                                    <h1 class="ul-banner-title headt"><%#Eval("heading") %></h1>
                                                    <p class="ul-banner-descr dds">
                                                        <%#Eval("subheading") %>
                                                    </p>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>

                </div>
            </div>

            <!-- Slider Navigation -->
            <div class="ul-banner-2-slider-navigation">
                <button class="prev">
                    <img src="assets/img/left-arrow.svg" alt="Previous Slide"></button>

                <div class="ul-banner-2-thumb-slider swiper">
                    <div class="swiper-wrapper">
                        <asp:Repeater ID="rptrSliderBottom" runat="server">
                            <ItemTemplate>
                                <div class="swiper-slide">
                                    <img src='admin/media/slider/<%#Eval("imagename")%>' alt='<%#Eval("heading") %>'>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                        <%--<div class="swiper-slide">
                            <img src="img/niem_bnr1.png" alt="Thumb 2">
                        </div>
                        <div class="swiper-slide">
                            <img src="img/niem_bnr2.png" alt="Thumb 3">
                        </div>--%>
                    </div>
                </div>

                <button class="next">
                    <img src="assets/img/right-arrow.svg" alt="Next Slide"></button>
            </div>
        </section>
        <!-- BANNER SECTION END -->

        <!-- BANNER SECTION END -->




<section class="ul-cta " style="margin-top:50px;">
            <div class="ul-container">
                <!-- <span class="ul-section-sub-title">Start Donating Poor People</span> -->
                <h2 class="ul-cta-title">Our Concept
                </h2>
                <p style="color: white;" class="ul-banner-descr">
                    <b>
                        <asp:Label ID="lblDescription" runat="server"></asp:Label>
                    </b>
                </p>
                <a href="our-concept.aspx" class="ul-btn"><i class="flaticon-fast-forward-double-right-arrows-symbol"></i>Read More</a>
            </div>
            <!-- <img src="assets/img/cta-vector.svg" alt="Vector" class="ul-cta-vector"> -->
        </section>




        <style>
            .n_bxdesign {
                padding: 10px;
                height: 100%;
                background: #f4f4f4;
                border-radius: 10px;
            }

            .maintpbar {
                padding-top: 50px;
                padding-bottom: 50px;
            }
        </style>

        <section class="maintpbar">

            <div class="container">
                <div class="row">

                    <div class="col-md-6 mt-2">
                        <div class="n_bxdesign">
                            <img src="img/icn/mentee.png" alt="">
                            <h4>Mentee
                            </h4>
                            <p>Early to growth-stage startup founders can apply and get expert guidance to navigate challenges & crises.</p>
                            <a href="mentee.aspx" class="ul-btn"><i class="flaticon-fast-forward-double-right-arrows-symbol"></i>Explore More</a>

                        </div>
                    </div>

                    <div class="col-md-6 mt-2">
                        <div class="n_bxdesign">
                            <img src="img/icn/metor.png" alt="">
                            <h4>Investor

                            </h4>
                            <p>
                                Established entrepreneurs with years of experience, now committed to empowering the young generation of founders through mentorship and strategic support.
                            </p>
                            <a href="mentor.aspx" class="ul-btn"><i class="flaticon-fast-forward-double-right-arrows-symbol"></i>Explore More</a>

                        </div>
                    </div>





                </div>
            </div>


        </section>








        <!-- ABOUT SECTION START -->
        <section class="ul-about ul-about-2 ul-section-spacing wow animate__fadeInUp">
            <div class="ul-container">
                <div class="row row-cols-md-2 row-cols-1 align-items-center gy-4 ul-about-row">
                    <asp:Repeater ID="rptrAbout" runat="server">
                        <ItemTemplate>


                            <div class="col">
                                <div class="ul-about-imgs ul-about-2-img">
                                    <div class="img-wrapper">
                                        <!-- <img src="assets/img/about-2-img.jpg" alt="Image"> -->
                                        <img src='admin/media/aboutus/<%#Eval("imageabout")%>' alt='<%#Eval("tagline")%>'>
                                    </div>

                                    <div class="ul-about-2-stat">
                                        <span class="number"><%#Eval("expyear")%>+</span>
                                        <span class="txt">Years Of Experience</span>
                                    </div>
                                </div>
                            </div>

                            <!-- txt -->

                            <div class="col">
                                <div class="ul-about-txt">
                                    <span class="ul-section-sub-title ul-section-sub-title--2">About US</span>
                                    <h2 class="ul-section-title"><%#Eval("tagline")%></h2>
                                    <p class="ul-section-descr">
                                        <%#Eval("shortdescription")%>
                                    </p>

                                    <div class="ul-about-bottom ul-about-2-bottom">
                                        <div class="ul-about-2-bottom-block">
                                            <div class="ul-about-2-bottom-block-icon">
                                                <img src="assets/img/mission.svg" alt="icon">
                                            </div>
                                            <div class="ul-about-2-bottom-block-txt">
                                                <h3 class="ul-about-2-bottom-block-title">Our Mission</h3>
                                                <p class="ul-about-2-bottom-block-descr"><%#Eval("shortmission")%></p>
                                            </div>
                                        </div>

                                        <div class="ul-about-2-bottom-block">
                                            <div class="ul-about-2-bottom-block-icon">
                                                <img src="assets/img/vision.svg" alt="icon">
                                            </div>
                                            <div class="ul-about-2-bottom-block-txt">
                                                <h3 class="ul-about-2-bottom-block-title">Our Vision</h3>
                                                <p class="ul-about-2-bottom-block-descr"><%#Eval("shortvission")%></p>
                                            </div>
                                        </div>
                                    </div>

                                    <a href="about.aspx" class="ul-btn"><i class="flaticon-fast-forward-double-right-arrows-symbol"></i>Explore More</a>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </section>
        <!-- ABOUT SECTION END -->






        <style>
            .mrgnbtm_mbl {
                margin-bottom: 80px;
            }

            @media only screen and (max-width: 700px) {
                .mrgnbtm_mbl {
                    margin-bottom: 20px;
                }
            }
        </style>






        <section class="ul-donations ul-section-spacing overflow-hidden" style="background: white;">
            <!-- heading -->
            <div class="ul-container">
                <div class="ul-section-heading ul-donations-heading justify-content-between text-center">
                    <div class="left">
                        <!-- <span class="ul-section-sub-title"><span class="txt">Help & Donate us</span></span> -->
                        <h2 class="ul-section-title">Our Trustees</h2>
                    </div>


                    <div class="ul-slider-nav ul-donations-slider-nav mviw_right">
                        <button class="prev " style="background: #0099ce; color: white;"><i class="flaticon-back"></i></button>
                        <button class="next" style="background: #0099ce; color: white"><i class="flaticon-next"></i></button>
                    </div>
                </div>
            </div>

            <!-- DONTATIONS slider -->
            <div class="ul-container wow animate__fadeInUp">
                <div class="ul-donations-slider swiper overflow-visible">
                    <div class="swiper-wrapper">


                        <asp:Repeater ID="rptrTurtee" runat="server">
                            <ItemTemplate>
                                <!-- single item -->
                                <div class="swiper-slide">
                                    <div class="ul-team-member">
                                        <div class="ul-team-member-img">
                                            <img src='admin/media/governingcouncil/<%#Eval("imagename")%>' alt='<%#Eval("name")%>'>
                                            <div class="ul-team-member-socials">
                                                <a href='<%#Eval("linkdin")%>' target="_blank"><i class="flaticon-linkedin-big-logo"></i></a>
                                                <a href='<%#Eval("twitter")%>' target="_blank"><i class="flaticon-twitter-1"></i></a>
                                            </div>
                                        </div>
                                        <div class="ul-team-member-info">
                                            <h3 class="ul-team-member-name"><a href="javascript:void(0)"><%#Eval("name")%></a></h3>
                                        </div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>


                    </div>

                    <div class="ul-dontations-slider-pagination d-none"></div>
                </div>
                <div class="text-center mt-4">
                    <a href="trustees.aspx" class="ul-btn">
                        <i class="flaticon-fast-forward-double-right-arrows-symbol"></i>View All
                    </a>
                </div>
            </div>
        </section>














        <style>
            .txtsz {
                font-size: 16px;
            }
        </style>





        <!-- Our Governing Council -->
        <section class="ul-donations ul-section-spacing overflow-hidden" style="background: #9dd7ec;">
            <!-- heading -->
            <div class="ul-container">
                <div class="ul-section-heading ul-donations-heading justify-content-between text-center">
                    <div class="left">
                        <h2 class="ul-section-title">Our Governing Council</h2>
                    </div>
                    <div class="ul-slider-nav ul-donations-slider-nav">
                        <button class="prev" style="background: #0099ce; color: white;"><i class="flaticon-back"></i></button>
                        <button class="next" style="background: #0099ce; color: white"><i class="flaticon-next"></i></button>
                    </div>
                </div>
            </div>

            <!-- Governing Council slider -->
            <div class="ul-container wow animate__fadeInUp">
                <div class="ul-donations-slider swiper overflow-visible">
                    <div class="swiper-wrapper">
                        <!-- Member 1 -->
                        <asp:Repeater ID="rptrGover" runat="server">
                            <ItemTemplate>
                                <div class="swiper-slide">
                                    <div class="ul-team-member">
                                        <div class="ul-team-member-img">
                                            <img src='admin/media/governingcouncil/<%#Eval("imagename")%>' alt='<%#Eval("name")%>'>
                                            <div class="ul-team-member-socials">
                                                <a href='<%#Eval("linkdin")%>' target="_blank"><i class="flaticon-linkedin-big-logo"></i></a>
                                                <a href='<%#Eval("twitter")%>' target="_blank"><i class="flaticon-twitter-1"></i></a>
                                            </div>
                                        </div>
                                        <div class="ul-team-member-info">
                                            <h3 class="ul-team-member-name"><a href="governing_council.aspx"><%#Eval("name")%></a></h3>
                                        </div>
                                    </div>
                                </div>


                            </ItemTemplate>
                        </asp:Repeater>


                    </div>

                    <div class="ul-dontations-slider-pagination d-none"></div>
                </div>
                <div class="text-center mt-4">
                    <a href="governing_council.aspx" class="ul-btn">
                        <i class="flaticon-fast-forward-double-right-arrows-symbol"></i>View All
                    </a>
                </div>
            </div>
        </section>


        <!-- Our Governing Council  -->













        <!-- SERVICES SECTION START -->
       <section class="ul-services ul-section-spacing">
    <div class="ul-container">

        <div class="ul-section-heading">
            <div>
                <span class="ul-section-sub-title">Mentorship in Action</span>
                <h2 class="ul-section-title">Real Stories &amp; Insights</h2>
            </div>

            <div class="ul-services-slider-nav ul-slider-nav position-static">
                <button type="button" class="prev">
                    <i class="flaticon-back"></i>
                </button>

                <button type="button" class="next">
                    <i class="flaticon-next"></i>
                </button>
            </div>
        </div>

        <!-- Swiper -->
        <div class="ul-services-slider swiper">
            <div class="swiper-wrapper">

                <asp:Repeater ID="rptrStories" runat="server">
                    <ItemTemplate>

                        <div class="swiper-slide">

                            <div class="ul-service video-trigger"
                                 data-bs-toggle="modal"
                                 data-bs-target="#videoModal"
                                 data-video-url='<%# "https://www.youtube.com/embed/" + Eval("urls") %>'>

                                <div class="video-box">

                                    <img src='<%# "https://img.youtube.com/vi/" + Eval("urls") + "/hqdefault.jpg" %>'
                                         alt="Video Thumbnail"
                                         class="video-thumbnail" />

                                    <div class="video-play-button">
                                        ▶
                                    </div>

                                </div>

                            </div>

                        </div>

                    </ItemTemplate>
                </asp:Repeater>

            </div>
        </div>

    </div>
</section>
<style>
/* ================================
   Stories / Video Slider
================================ */

.ul-services-slider {
    width: 100%;
    overflow: hidden !important;
}

.ul-services-slider .swiper-wrapper {
    display: flex;
}

.ul-services-slider .swiper-slide {
    height: auto;
    box-sizing: border-box;
}

.video-box {
    position: relative;
    width: 100%;
    height: 350px;
    overflow: hidden;
    cursor: pointer;
    border-radius: 8px;
}

.video-thumbnail {
    width: 100%;
    height: 100%;
    display: block;
    object-fit: cover;
}

.video-play-button {
    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);

    width: 65px;
    height: 65px;
    border-radius: 50%;

    background: rgba(0, 0, 0, 0.65);
    color: #fff;

    display: flex;
    align-items: center;
    justify-content: center;

    font-size: 28px;
    line-height: 1;
    padding-left: 4px;

    pointer-events: none;
}


/* ================================
   MOBILE
================================ */

@media (max-width: 767px) {

    .ul-services-slider {
        width: 100%;
        overflow: hidden !important;
    }

    .ul-services-slider .swiper-slide {
        width: 100% !important;
    }

    .video-box {
        height: 280px;
    }

    .video-play-button {
        width: 55px;
        height: 55px;
        font-size: 24px;
    }

    .ul-services-slider-nav {
        display: flex;
    }
}


/* ================================
   SMALL MOBILE
================================ */

@media (max-width: 480px) {

    .video-box {
        height: 240px;
    }

    .ul-services-slider {
        margin-left: 0;
        margin-right: 0;
    }
}</style>
        <!-- SERVICES SECTION END -->
<script>
    document.addEventListener("DOMContentLoaded", function () {

        var servicesSlider = new Swiper(".ul-services-slider", {

            slidesPerView: 1,
            spaceBetween: 15,

            loop: false,

            speed: 600,

            watchOverflow: true,

            navigation: {
                nextEl: ".ul-services-slider-nav .next",
                prevEl: ".ul-services-slider-nav .prev"
            },

            breakpoints: {

                /* Mobile */
                0: {
                    slidesPerView: 1,
                    spaceBetween: 15
                },

                /* Tablet */
                768: {
                    slidesPerView: 2,
                    spaceBetween: 20
                },

                /* Desktop */
                992: {	
                    slidesPerView: 3,
                    spaceBetween: 20
                },

                /* Large Desktop */
                1200: {
                    slidesPerView: 4,
                    spaceBetween: 25
                }
            }

        });

    });
</script>




        <section class="ptnr_main" style="background: none;">
            <div class="container">
                <div class="ul-section-heading">
                    <div class="left">
                        <h2 class="ul-section-title">NIEM’s Certifications</h2>
                    </div>
                </div>

                <!-- Swiper Container -->
                <div class="swiper mySwiper mt-4">
                    <div class="swiper-wrapper">
                        <asp:Repeater ID="rptrCertification" runat="server">
                            <ItemTemplate>
                                <div class="swiper-slide">
                                    <div class="">
                                        <img class="img-fluid" src='admin/media/certifications/<%#Eval("imagename")%>' alt="">
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                        <!-- Slide 1 -->



                    </div>
                </div>
            </div>
        </section>












        <!-- CTA(CALL TO ACTION) SECTION START -->
        
        <!-- CTA(CALL TO ACTION) SECTION END -->


        <!-- TESTIMONIAL SECTION START -->
        <section class="ul-testimonial ul-section-spacing">
            <div class="ul-testimonial-container">
                <div class="ul-section-heading text-center">
                    <div>
                        <span class="ul-section-sub-title">Testimonials</span>
                        <h2 class="ul-section-title">Hear From Our Community</h2>
                    </div>
                </div>

                <div class="ul-testimonial-slider swiper">
                    <div class="swiper-wrapper">
                        <asp:Repeater ID="rptrTestimonial" runat="server" >
                            <ItemTemplate>
                                <%--<div class="swiper-slide" data-bs-toggle="modal" data-bs-target="#exampleModal">--%>
                                <div class="swiper-slide test1" onclick="getDivId(<%#Eval("id")%>)" id='<%#Eval("id")%>'>
                                    <div class="ul-review">

                                        <p class="ul-review-descr" style="text-align: justify;">
                                            <%#Eval("review").ToString().Length < 400 ?Eval("review"):Eval("review").ToString().Substring(0,397)+"..."%>
                                            </p>
                                        <div class="ul-review-bottom">
                                            <div class="ul-review-reviewer">
                                                <div class="reviewer-image">
                                                    <img src='admin/media/testimonials/<%#Eval("imagename")%>' alt="reviewer image">
                                                </div>
                                                <div>
                                                    <h3 class="reviewer-name"><%#Eval("name")%></h3>
                                                    <span class="reviewer-role"><%#Eval("post")%></span>
                                                </div>
                                            </div>

                                            <!-- icon -->
                                            <div class="ul-review-icon"><i class="flaticon-left"></i></div>
                                        </div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                        <!-- single slide -->





                    </div>

                    <div class="ul-testimonial-slider-pagination"></div>
                </div>

            </div>
        </section>
        <!-- TESTIMONIAL SECTION END -->




        <!-- BLOG SECTION START -->
        <section class="ul-blogs-2 ul-section-spacing">
            <div class="ul-container wow animate__fadeInUp">
                <div class="ul-section-heading">
                    <div class="left">
                        <span class="ul-section-sub-title">Latest Blog </span>
                        <h2 class="ul-section-title">Read Our Latest News</h2>
                    </div>

                    <a href="blog.aspx" class="ul-btn"><i class="flaticon-fast-forward-double-right-arrows-symbol"></i>All Blogs</a>
                </div>

                <div class="row row-cols-md-3 row-cols-2 row-cols-xxs-1 ul-bs-row justify-content-center">
                    <!-- single blog -->


                    <asp:Repeater ID="rptrSuccess" runat="server">
                        <ItemTemplate>
                            <div class="col">
                                <div class="ul-blog ul-blog-2">
                                    <div class="ul-blog-img">
                                        <img src='admin/media/blog/<%#Eval("imagename")%>' alt="Blog Image">
                                        <!-- <img src="assets/img/blog-1.jpg" alt="Blog Image"> -->
                                        <%--<div class="date">
                                            <span class="number">15</span>
                                            <span class="txt">Dec</span>
                                        </div>--%>
                                    </div>
                                    <div class="ul-blog-txt">
                                        <a href='blog-details.aspx?id=<%#Eval("id") %>' class="ul-blog-title">
                                            <%#Eval("title").ToString().Length < 32 ?Eval("title"):Eval("title").ToString().Substring(0,29)+"..."%>
                                            </a>
                                        <a href='blog-details.aspx?id=<%#Eval("id") %>' class="ul-blog-btn">Read More <span class="icon"><i class="flaticon-next"></i></span></a>
                                    </div>
                                </div>
                            </div>

                        </ItemTemplate>
                    </asp:Repeater>




                </div>
            </div>
        </section>
        <!-- BLOG SECTION END -->


        <!-- our patner -->

        <style>
            .ptnr_main {
                background: #9dd7ec;
            }

            .patner_bx {
                background: white;
                box-shadow: rgba(99, 99, 99, 0.2) 0px 2px 8px 0px;
            }

            .ptnr_main {
                padding-top: 60px;
                padding-bottom: 60px;
            }
        </style>


        <!-- Swiper CSS -->
        <!-- <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@9/swiper-bundle.min.css" /> -->
        <div runat="server" id="divPartner">
            <section class="ptnr_main">
                <div class="container">
                    <div class="ul-section-heading">
                        <div class="left">
                            <h2 class="ul-section-title">Our Partners</h2>
                        </div>
                    </div>

                    <!-- Swiper -->
                    <div class="swiper mySwiper mt-4">
                        <div class="swiper-wrapper">

                            <!-- Repeatable Partner Slide -->
                            <asp:Repeater ID="rptrPartners" runat="server">
                                <ItemTemplate>
                                    <div class="swiper-slide">
                                        <div class="patner_bx">
                                            <img class="img-fluid" src='admin/media/partners/<%#Eval("imagename")%>' alt="">
                                        </div>
                                    </div>

                                </ItemTemplate>
                            </asp:Repeater>

                            <!-- Add more .swiper-slide as needed -->

                        </div>
                    </div>
                </div>
            </section>
        </div>
        <!-- Swiper JS -->
        <script src="https://cdn.jsdelivr.net/npm/swiper@9/swiper-bundle.min.js"></script>

        <!-- Swiper Init Script -->
        <script>
            var swiper = new Swiper(".mySwiper", {
                loop: true,
                autoplay: {
                    delay: 2000,
                    disableOnInteraction: false,
                },
                slidesPerView: 1,
                spaceBetween: 10,
                breakpoints: {
                    576: {
                        slidesPerView: 2
                    },
                    768: {
                        slidesPerView: 3
                    },
                    992: {
                        slidesPerView: 4
                    },
                    1200: {
                        slidesPerView: 6
                    }
                }
            });
        </script>







        <!-- <section class="ptnr_main">


        <div class="container">
            <div class="ul-section-heading">
                <div class="left">
                    
                    <h2 class="ul-section-title"> Our Partners</h2>
                </div>

               
            </div>
            <div class="row">

                <div class="col-md-2 col-sm-4 mt-4">
                    <div class="patner_bx">
                        <img class="img-fluid" src="img/partner-logo.png" alt="">

                    </div>

                </div>

                <div class="col-md-2 col-sm-4 mt-4">
                    <div class="patner_bx">
                        <img class="img-fluid" src="img/partner-logo.png" alt="">

                    </div>

                </div>


                <div class="col-md-2 col-sm-4 mt-4">
                    <div class="patner_bx">
                        <img class="img-fluid" src="img/partner-logo.png" alt="">

                    </div>

                </div>


                <div class="col-md-2 col-sm-4 mt-4">
                    <div class="patner_bx">
                        <img class="img-fluid" src="img/partner-logo.png" alt="">

                    </div>

                </div>


                <div class="col-md-2 col-sm-4 mt-4">
                    <div class="patner_bx">
                        <img class="img-fluid" src="img/partner-logo.png" alt="">

                    </div>

                </div>


                <div class="col-md-2 col-sm-4 mt-4">
                    <div class="patner_bx">
                        <img class="img-fluid" src="img/partner-logo.png" alt="">

                    </div>

                </div>

            </div>
          
        </div>

    </section> -->

        <!-- our patner end -->





        <style>
            .line_h {
                line-height: 1.0;
            }
        </style>



        <!-- FAQs SECTION START -->
        <div class="container my-5">
            <h2 class="text-center mb-4">Frequently Asked Questions</h2>

            <div class="accordion" id="faqAccordion">
                <asp:Repeater ID="rptrFaq" runat="server">
                    <ItemTemplate>


                        <div class="accordion-item">
                            <h2 class="accordion-header" id="heading<%#Eval("id") %>">
                                <asp:PlaceHolder ID="PlaceHolder2" runat="server" Visible='<%#Container.ItemIndex ==0  %>'>
                                    <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target='#faq<%#Eval("id") %>' aria-expanded="true" aria-controls='faq<%#Eval("id") %>'>
                                        <%#Eval("question") %>
                                    </button>
                                </asp:PlaceHolder>
                                <asp:PlaceHolder ID="PlaceHolder1" runat="server" Visible='<%#Container.ItemIndex !=0  %>'>
                                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target='#faq<%#Eval("id") %>' aria-expanded="false" aria-controls='faq<%#Eval("id") %>'>

                                        <%#Eval("question") %>
                                    </button>
                                </asp:PlaceHolder>
                            </h2>
                            <asp:PlaceHolder ID="PlaceHolder3" runat="server" Visible='<%#Container.ItemIndex ==0  %>'>
                                <div id="faq<%#Eval("id") %>" class="accordion-collapse collapse show" aria-labelledby='heading<%#Eval("id") %>' data-bs-parent="#faqAccordion">
                                    <div class="accordion-body">
                                        <%#Eval("answer") %>
                                    </div>
                                </div>
                            </asp:PlaceHolder>
                            <asp:PlaceHolder ID="PlaceHolder4" runat="server" Visible='<%#Container.ItemIndex !=0  %>'>
                                <div id="faq<%#Eval("id") %>" class="accordion-collapse collapse" aria-labelledby='heading<%#Eval("id") %>' data-bs-parent="#faqAccordion">

                                    <div class="accordion-body">

                                        <%#Eval("answer") %>
                                    </div>
                                </div>
                            </asp:PlaceHolder>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
                <%-- <div class="accordion-item">
                    <h2 class="accordion-header" id="headingTwo">
                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq2" aria-expanded="false" aria-controls="faq2">
                            Is there any cost to join the mentorship program?
                        </button>
                    </h2>
                    <div id="faq2" class="accordion-collapse collapse" aria-labelledby="headingTwo" data-bs-parent="#faqAccordion">
                        <div class="accordion-body">
                            No, there is no financial cost for the chosen startups. NIEM awards a fully sponsored annual scholarship covering all services worth ₹1,20,000 in credits. However, active participation and discipline are mandatory. Mentorship may be withdrawn if a mentee fails to engage meaningfully or violates the program’s values.
                        </div>
                    </div>
                </div>

                <div class="accordion-item">
                    <h2 class="accordion-header" id="headingThree">
                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq3" aria-expanded="false" aria-controls="faq3">
                            How long does the mentorship last, and what is expected from mentees?
                        </button>
                    </h2>
                    <div id="faq3" class="accordion-collapse collapse" aria-labelledby="headingThree" data-bs-parent="#faqAccordion">
                        <div class="accordion-body">
                            <p>The scholarship is valid for 12 months, during which startups can redeem services at their pace. However, monthly check-ins are mandatory. Mentees are expected to:</p>

                            <p class="line_h"><b>1) Engage consistently and communicate openly</b></p>
                            <p class="line_h"><b>2) Be disciplined and open to suggestions and feedback</b></p>
                            <p class="line_h"><b>3) Maintain professional, ethical conduct aligned with NIEM’s values </b></p>
                            <p class="line_h"><b>4)Submit a monthly progress report. </b></p>
                            <p class="line_h"><b>5) High confidentiality is maintained by NIEM w.r.t. sensitive and personal information shared by mentees that needs to be kept confidential. </b></p>
                            <p>NIEM reserves the right to terminate the mentorship if these expectations are not met. Even Mentees are free to end their program as and when they feel like, without any obligation. </p>
                            <p><i>Note: There has to be an agreement with each mentee where we have full right to use audio, video & written content of mentorship for promotional and educational purposes while safeguarding reasonable confidentiality rights regarding sensitive information about the Startups business secrets. </i></p>
                        </div>
                    </div>
                </div>


                <div class="accordion-item">
                    <h2 class="accordion-header" id="headingTwo">
                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq4" aria-expanded="false" aria-controls="faq4">
                            What do startups receive from NIEM's mentorship?
                        </button>
                    </h2>
                    <div id="faq4" class="accordion-collapse collapse" aria-labelledby="headingTwo" data-bs-parent="#faqAccordion">
                        <div class="accordion-body">
                            <p>Selected startups are awarded a mentorship scholarship worth ₹1,20,000, provided as credit points (1 credit = ₹1), redeemable over 12 months. These credits can be used for:</p>
                            <p class="line_h"><b>1) Pitch deck review & feedback</b></p>
                            <p class="line_h"><b>2) One-on-one mentorship with seasoned founders and investors</b></p>
                            <p class="line_h"><b>3) Team-building and hiring guidance</b></p>
                            <p class="line_h"><b>4) Bi-Monthly strategic check-ins</b></p>
                            <p class="line_h"><b>5) Investment and business development guidance. </b></p>
                            <p class="line_h"><b>6) Beyond credits, mentees gain exclusive access to NIEM’s investor network, events, and potential investors & customers.</b></p>

                        </div>
                    </div>
                </div>

                <div class="accordion-item">
                    <h2 class="accordion-header" id="headingTwo">
                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq5" aria-expanded="false" aria-controls="faq5">
                            What is the selection criteria for mentees?
                        </button>
                    </h2>
                    <div id="faq5" class="accordion-collapse collapse" aria-labelledby="headingTwo" data-bs-parent="#faqAccordion">
                        <div class="accordion-body">


                            <p>NIEM selects founders based on:</p>
                            <p class="line_h"><b>1) Stage of the startup MVP-ready, (preferably with early revenue)</b></p>
                            <p class="line_h"><b>2) Clarity of vision, intent and discipline of the founders.</b></p>
                            <p class="line_h"><b>3) Coachability and commitment to learning</b></p>
                            <p class="line_h"><b>4) Execution capability and potential for scale</b></p>
                            <p class="line_h"><b>5) Potential for Social impact by the Startup.</b></p>
                            <p class="line_h"><b>6) Uniqueness of the business idea and business plan.</b></p>
                        </div>
                    </div>
                </div>--%>
            </div>
        </div>

        <!-- FAQs SECTION END -->
    </main>


    <!-- video modal -->
    <div class="modal fade" id="videoModal" tabindex="-1" aria-labelledby="videoModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-body p-0">
                    <div class="ratio ratio-16x9">
                        <iframe id="videoIframe" src="" allowfullscreen allow="autoplay; encrypted-media;"></iframe>
                    </div>
                </div>
            </div>
        </div>
    </div>



    <script>
        const videoModal = document.getElementById('videoModal');
        const videoIframe = document.getElementById('videoIframe');

        videoModal.addEventListener('show.bs.modal', function (event) {
            const trigger = event.relatedTarget;
            const videoUrl = trigger.getAttribute('data-video-url');
            videoIframe.src = videoUrl + "?autoplay=1";
        });

        videoModal.addEventListener('hidden.bs.modal', function () {
            videoIframe.src = "";
        });
    </script>

    <!-- video modal end -->




    <div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="exampleModalLabel">Testimonials
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p id="txtReview"></p>
                    <h4 id="txtName"></h4>
                    <p id="txtpost"></p>
                </div>
                <div class="modal-footer">
                    <!-- <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                <button type="button" class="btn btn-primary">Save changes</button> -->
                </div>
            </div>
        </div>
    </div>




    <script>
        var swiper = new Swiper('.ul-services-slider', {
            slidesPerView: 4,
            spaceBetween: 30,
            navigation: {
                nextEl: '.next',
                prevEl: '.prev',
            },
            breakpoints: {
                1024: {
                    slidesPerView: 4 // Desktop
                },
                768: {
                    slidesPerView: 2 // Tablet
                },
                480: {
                    slidesPerView: 1 // Mobile
                }
            }
        });
    </script>


    <script>
        var swiper = new Swiper(".mySwiper", {
            slidesPerView: 6,
            spaceBetween: 20,
            loop: true,
            autoplay: {
                delay: 2000,
                disableOnInteraction: false,
            },
            breakpoints: {
                320: {
                    slidesPerView: 1,
                },
                576: {
                    slidesPerView: 3,
                },
                768: {
                    slidesPerView: 4,
                },
                992: {
                    slidesPerView: 5,
                },
                1200: {
                    slidesPerView: 6,
                }
            }
        });
    </script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <script>
        function getDivId(event) {
            $.ajax({
                type: "POST",
                url: "Default.aspx/GetReview",
                data: '{searchs:"' + event + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    var customers = response.d;
                    $(customers).each(function () {
                        document.getElementById("txtReview").innerHTML = this.review;
                        document.getElementById("txtName").innerHTML = this.name;
                        document.getElementById("txtpost").innerHTML = this.post;
                        $('#exampleModal').modal('show');
                    });
                },
                failure: function (response) {
                    alert('hiii error');
                },
                error: function (response) {
                    alert('error');
                }
            });
        }
    </script>
</asp:Content>

