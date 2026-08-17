<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="about.aspx.cs" Inherits="about" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <main>
        <!-- BREADCRUMBS SECTION START -->
        <section class="ul-breadcrumb ul-section-spacing">
            <div class="ul-container">
                <h2 class="ul-breadcrumb-title">About Us</h2>
                <ul class="ul-breadcrumb-nav">
                    <li><a href="Default.aspx">Home</a></li>
                    <li><span class="separator"><i class="flaticon-right"></i></span></li>
                    <li><a href="about.aspx">About Us</a></li>
                </ul>
            </div>
        </section>
        <!-- BREADCRUMBS SECTION END -->

        <asp:Repeater ID="rptrAbout" runat="server">
            <ItemTemplate>
                <!-- ABOUT SECTION START -->
                <section class="ul-about ul-about-2 ul-section-spacing wow animate__fadeInUp">
                    <div class="ul-container">
                        <div class="row row-cols-md-2 row-cols-1 align-items-center gy-4 ul-about-row">
                            <div class="col">
                                <div class="ul-about-imgs ul-about-2-img">
                                    <div class="img-wrapper">
                                        <!-- <img src="assets/img/about-2-img.jpg" alt="Image"> -->
                                        <img src='admin/media/aboutus/<%#Eval("imageabout")%>' alt="Image">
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
                                    <%#Eval("description")%>

                                </div>
                            </div>
                        </div>
                    </div>
                </section>
                <!-- ABOUT SECTION END -->
                <!-- MISSION, VISION, HISTORY SECTION START -->
                <section class="ul-about-tabs ul-events ul-section-spacing pt-0">
                    <div class="ul-container">
                        <!-- heading -->
                        <div class="ul-section-heading align-items-center wow animate__fadeInUp">
                            <div class="left mt-3">
                                <span class="ul-section-sub-title">Our Mission & Our Vision</span>
                                <h2 class="ul-section-title text-white">Empowering Entrepreneurs, Envisioning Growth</h2>
                            </div>
                            <!-- <a href="events.html" class="ul-btn"><i class="flaticon-fast-forward-double-right-arrows-symbol"></i> Donate Now</a> -->
                        </div>

                        <!-- tab group -->
                        <div class="tab-group">

                            <div class="tab-navs ul-about-tabs-nav mb-5">
                                <a class="tab-nav active" data-tab="tab-mission">Our Mission </a>
                                <a class="tab-nav" data-tab="tab-vision">Our Vision</a>
                                <!-- <button class="tab-nav" data-tab="tab-history">/Our History</button> -->
                            </div>


                            <!-- tabs -->
                            <div class="ul-about-tabs-wrapper">
                                <div id="tab-mission" class="ul-tab ul-about-tab active">
                                    <div class="ul-about-tab-img">
                                        <img src='admin/media/aboutus/<%#Eval("missionimage")%>' alt="Image">
                                        <!-- <img src="assets/img/mission-img.jpg" alt="Image"> -->
                                    </div>

                                    <div class="ul-about-tab-txt">
                                        <h3 class="ul-about-tab-title">Our Mission </h3>
                                        <p class="ul-about-tab-descr"><%#Eval("mission")%></p>


                                    </div>
                                </div>

                                <!-- tab 02 / vision -->
                                <div id="tab-vision" class="ul-tab ul-about-tab">
                                    <div class="ul-about-tab-img">
                                        <img src='admin/media/aboutus/<%#Eval("vissionimage")%>' alt="Image">
                                        <!-- <img src="assets/img/why-join.jpg" alt="Image"> -->
                                    </div>

                                    <div class="ul-about-tab-txt">
                                        <h3 class="ul-about-tab-title">Our Vision</h3>
                                        <p class="ul-about-tab-descr"><%#Eval("vission")%></p>

                                    </div>
                                </div>

                                <!-- tab 03 /  -->
                                <!-- <div id="tab-history" class="ul-tab ul-about-tab">
                         <div class="ul-about-tab-img">
                             <img src="assets/img/contact-img.jpg" alt="Image">
                         </div>

                         <div class="ul-about-tab-txt">
                             <h3 class="ul-about-tab-title">Our History</h3>
                             <p class="ul-about-tab-descr">Integer lobortis, velit quis facilisis pellentesque, massa quam pretium ligula, eget mattis arcu elit at nisi. Nullam nec enim at urna tempor fringilla. Vestibulum sed nibh laoreet, vulputate nibh a, sollicitudin arcu. Nam tempus nisl arcu. Phasellus cursus et tellus eget tincidunt. Phasellus mattis sagittis luctus. Maecenas vel justo sollicitudin, laoreet mauris vitae, rutrum urna.</p>

                             <p class="ul-about-tab-descr">Integer lobortis, velit quis facilisis pellentesque, massa quam pretium ligula, eget mattis arcu elit at nisi. Nullam nec enim at urna tempor fringilla. Vestibulum sed nibh laoreet, vulputate nibh a, sollicitudin arcu. Nam tempus nisl arcu. Phasellus cursus et tellus eget tincidunt. Phasellus mattis sagittis luctus. Maecenas vel justo sollicitudin, laoreet mauris vitae, rutrum urna.</p>

                             <p class="ul-about-tab-descr">Integer lobortis, velit quis facilisis pellentesque, massa quam pretium ligula, eget mattis arcu elit at nisi. Nullam nec enim at urna tempor fringilla. Vestibulum sed nibh laoreet, vulputate nibh a, sollicitudin arcu. Nam tempus nisl arcu. Phasellus cursus et tellus eget tincidunt. Phasellus mattis sagittis luctus. Maecenas vel justo sollicitudin, laoreet mauris vitae, rutrum urna.</p>
                         </div>
                     </div> -->
                            </div>



                        </div>

                        <!-- vectors -->
                        <div class="ul-events-vectors">
                            <img src="assets/img/events-vector-2.svg" alt="Events Image" class="vector-2">
                        </div>
                    </div>
                </section>
                <!-- MISSION, VISION, HISTORY SECTION END -->
            </ItemTemplate>
        </asp:Repeater>





    </main>
</asp:Content>

