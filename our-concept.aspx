<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="our-concept.aspx.cs" Inherits="our_concept" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <main>
    <!-- BREADCRUMBS SECTION START -->
    <section class="ul-breadcrumb ul-section-spacing">
            <div class="ul-container">
                <h2 class="ul-breadcrumb-title">Our Concept
                </h2>
                <ul class="ul-breadcrumb-nav">
                    <li><a href="Default.aspx">Home</a></li>
                    <li><span class="separator"><i class="flaticon-right"></i></span></li>
                    <li><a href="about.aspx">Our Concept
                    </a></li>
                </ul>
            </div>
        </section>
    <!-- BREADCRUMBS SECTION END -->





    <style>
        .cls_pnew {
            color: white;
        }

        .pdngtpb {
            padding-top: 70px;
            padding-bottom: 70px;
            text-align: start;
        }
    </style>




    <section class="ul-cta pdngtpb">
        <div class="ul-container">

        <div class="row align-items-center">
                <%--<!-- Left Column -->
                <div class="col-md-6 mb-4">
                    <h2 class="fw-bold mb-3" style="color:white;">Our Concept
                    </h2>
                    <p class=" cls_pnew" style="color:white;text-align:justify;">
                    NIEM aims to address the needs of today's youth by providing practical and pragmatic mentorship to young entrepreneurs. While there are numerous institutes and organizations offering academic training and courses in entrepreneurship, NIEM recognizes the importance of leveraging the wisdom and experience of successful entrepreneurs to guide and support the next generation. Its focus will be to:
                    </p>
                </div>

                <!-- Right Column -->
                <div class="col-md-6">
                    <ul class="list-unstyled">
                        <li class="mb-3 cls_pnew">
                            <i class="flaticon-next me-2"></i>
                            Develop strategic business thinking in mentees through guidance from successful mentors.
                        </li>
                        <li class="mb-3 cls_pnew">
                            <i class="flaticon-next me-2"></i>
                            Mentor will help mentee analyze his problems in a logical and critical manner by asking the right questions.
                        </li>
                        <li class="mb-3 cls_pnew">
                            <i class="flaticon-next me-2"></i>
                            Mentoring will be done according to the mentees’ state of mind and state of business.
                        </li>
                        <li class="mb-3 cls_pnew">
                            <i class="flaticon-next me-2"></i>
                            Our mentors are putting in their time and effort as their way to give back to society and contribute to the growth of entrepreneurship in the country.
                        </li>
                        <li class="mb-3 cls_pnew">
                            <i class="flaticon-next me-2"></i>
                            NIEM and our mentors can help entrepreneurs connect with our network for exploring business possibilities to support their business.
                        </li>
                        <li class="mb-3 cls_pnew">
                            <i class="flaticon-next me-2"></i>
                            Young entrepreneurs can access our resource library that includes case studies, inspiring stories, research papers, videos etc. to hone their skills & knowledge or engage professionals from our expert panel.
                        </li>
                        <li class="mb-3 cls_pnew">
                            <i class="flaticon-next me-2"></i>
                            Supporting Incubators in their capacity building for more effectively helping their incubatees overcome challenges.
                        </li>
                    </ul>
                </div>--%>
            <asp:Label ID="lblDetails" runat="server"></asp:Label>
            </div>


            <!-- <h2 class="ul-cta-title">Our Concept
            </h2>
            <p class="cls_pnew"><b>NIEM aims to address the needs of today's youth by providing practical and pragmatic mentorship to young entrepreneurs. While there are numerous institutes and organizations offering academic training and courses in entrepreneurship, NIEM recognizes the importance of leveraging the wisdom and experience of successful entrepreneurs to guide and support the next generation. Its focus will be to:</b></p>
            <div style="text-align: left;" class="mt-5">
                <p class="cls_pnew"><b>Develop strategic business thinking in mentees through guidance from successful mentors.</b></p>
                <p class="cls_pnew"><b>Mentor will help mentee analyze his problems in a logical and critical manner by asking the right questions.</b></p>
                <p class="cls_pnew"><b>Mentoring will be done according to the mentees’ state of mind and state of business.</b></p>
                <p class="cls_pnew"><b>Our mentors are putting in their time and effort as their way to give back to society and contribute to the growth of entrepreneurship in the country.</b></p>
                <p class="cls_pnew"><b>NIEM and our mentors can help entrepreneurs connect with our network for exploring business possibilities to support their business.</b></p>
                <p class="cls_pnew"><b>Young entrepreneurs can access our resource library that includes case studies, inspiring stories, research papers, videos etc. to hone their skills & knowledge or engage professionals from our expert panel.</b></p>
                <p class="cls_pnew"><b>Supporting Incubators in their capacity building for more effectively helping their incubatees overcome challenges.</b></p> -->
            </div>

            
        </div>
      
    </section>




 



</main>
</asp:Content>

