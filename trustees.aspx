<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="trustees.aspx.cs" Inherits="trustees" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <main>
        <!-- BREADCRUMBS SECTION START -->
        <section class="ul-breadcrumb ul-section-spacing">
            <div class="ul-container">
                <h2 class="ul-breadcrumb-title">Trustees
                </h2>
                <ul class="ul-breadcrumb-nav">
                    <li><a href="index.php">Home</a></li>
                    <li><span class="separator"><i class="flaticon-right"></i></span></li>
                    <li><a href="javascript:voide(0)">Trustees
                    </a></li>
                </ul>
            </div>
        </section>
        <!-- BREADCRUMBS SECTION END -->



        <div class="ul-section-spacing">
            <div class="ul-container">
                <div class="ul-team-details">
                    <!-- Mr. Kishore Khaitan -->
                    <asp:Repeater ID="rptrGover" runat="server">
                        <ItemTemplate>
                            <div class="row justify-content-center align-items-center ">
                                 <div class="col-md-1"></div>
                                <div class="col-md-3">
                                    <div class="ul-team-details-img wow animate__fadeInUp">
                                        <!-- <img src="assets/img/team-details-img.jpg" alt="team member image"> -->
                                        <img src='admin/media/governingcouncil/<%#Eval("imagename")%>' alt='<%#Eval("name")%>'>
                                    </div>
                                </div>
                                <!-- <div class="col-lg-1"></div> -->

                                <div class="col-md-6">
                                    <!-- txt -->
                                    <div class="txt wow animate__fadeInUp ps-2">
                                        <h3 class="ul-team-details-name ul-section-title"><%#Eval("name")%></h3>
                                        <%#Eval("biodata")%>








                                        <!-- social links -->
                                        <div class="ul-team-details-socials mt-3">

                                            <a href='<%#Eval("linkdin")%>' target="_blank"><i class="flaticon-linkedin-big-logo"></i></a>
                                            <a href='<%#Eval("twitter")%>' target="_blank"><i class="flaticon-twitter-1"></i></a>
                                        </div>





                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>

                </div>
            </div>
        </div>





    </main>
</asp:Content>

