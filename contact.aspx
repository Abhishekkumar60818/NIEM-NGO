<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="contact.aspx.cs" Inherits="contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <main>
        <!-- BREADCRUMBS SECTION START -->
        <section class="ul-breadcrumb ul-section-spacing">
            <div class="ul-container">
                <h2 class="ul-breadcrumb-title">Contact us</h2>
                <ul class="ul-breadcrumb-nav">
                    <li><a href="Default.aspx">Home</a></li>
                    <li><span class="separator"><i class="flaticon-right"></i></span></li>
                    <li><a href="contact.aspx">Contact us</a></li>
                </ul>
            </div>
        </section>
        <!-- BREADCRUMBS SECTION END -->
        <style>
            .ct_box {
                height: 100%;
            }
        </style>


        <!-- CONTACT INFOS SECTION START -->
        <div class="ul-contact-infos">
            <div class="ul-section-spacing ul-container">
                <div class="row row-cols-md-3 row-cols-2 row-cols-xxs-1 ul-bs-row">
                    <!-- single info -->


                    <!-- single info -->
                    <div class="col">
                        <div class="ul-contact-info ct_box">
                            <div class="icon"><i class="flaticon-comment"></i></div>
                            <div class="txt">
                                <span class="title">Email Us:</span>
                                <a href="mailto:info@niem.ngo">info@niem.ngo
                                </a>
                            </div>
                        </div>
                    </div>
                    <!-- single info -->


                    <div class="col">
                        <div class="ul-contact-info ct_box">
                            <div class="icon"><i class="flaticon-phone-call"></i></div>
                            <div class="txt">
                                <span class="title">Phone number</span>
                                <a href="tel:+919929907752">+91 99299 07752</a>
                            </div>
                        </div>
                    </div>

                    <div class="col">
                        <div class="ul-contact-info ct_box">
                            <div class="icon"><i class="flaticon-location"></i></div>
                            <div class="txt">
                                <span class="title">Address</span>
                                <span class="descr">E418, Road14, Vishwakarma Industrial Area, Jaipur, Rajasthan 302013</span>

                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- CONTACT INFOS SECTION END -->

        <!-- CONTACT SECTION START -->
        <section class="ul-inner-contact ul-section-spacing">
            <div class="ul-section-heading justify-content-center text-center">
                <div>
                    <span class="ul-section-sub-title">Contact us</span>
                    <h2 class="ul-section-title">Feel Free To Write Us Anytime</h2>
                </div>
            </div>

            <div class="ul-inner-contact-container">
                <div  class="ul-contact-form ul-form">
                    <div class="row row-cols-2 row-cols-xxs-1 ul-bs-row">
                        <div class="col-lg-6">
                            <div class="form-group">
                                <asp:TextBox ID="txtName" runat="server" placeholder="Your Name" required></asp:TextBox>
                                <%--<input type="text" name="name" id="ul-contact-name" placeholder="Your Name">--%>
                            </div>
                        </div>
                        <div class="col-lg-6">
                            <div class="form-group">
                                <%--<input type="email" name="email" id="ul-contact-email" placeholder="Email Address">--%>
                                 <asp:TextBox ID="txtEmail" TextMode="Email" runat="server" placeholder="Email Address" required></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-lg-6">
                            <div class="form-group">
                                <%--<input type="text" name="subject" id="ul-contact-subject" placeholder="Mobile Number">--%>
                                 <asp:TextBox ID="txtMobile" runat="server" TextMode="Phone" placeholder="Mobile Number" required></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-lg-6">
                            <div class="form-group">
                                <%--<input type="text" name="subject" id="ul-contact-subject" placeholder="Subject">--%>
                                 <asp:TextBox ID="txtSubject" runat="server" placeholder="Subject" required></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-12">
                            <div class="form-group">
                                <%--<textarea name="message" id="ul-contact-msg" placeholder="Type your message"></textarea>--%>
                                 <asp:TextBox ID="txtMsg" runat="server" TextMode="MultiLine" Rows="5" placeholder="Type your message" required></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-12 text-center">
                            <asp:LinkButton ID="btnSubmit" runat="server" Text="Get in Touch" CssClass="ul-btn" OnClick="btnSubmit_Click" />
                            <%--<button class="ul-btn"><i class="flaticon-fast-forward-double-right-arrows-symbol"></i>Get in Touch</button>--%>
                        </div>
                    </div>
                </div>
            </div>
        </section>
        <!-- CONTACT SECTION END -->


        <!-- MAPS SECTION START -->
        <div class="ul-contact-map">
            <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3555.0774946041765!2d75.79078867450819!3d26.996098256503917!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x396db27ac0095487%3A0x28f0089ecd464000!2sBasant%20Fibertek!5e0!3m2!1sen!2sin!4v1747899415694!5m2!1sen!2sin" width="100%" height="" style="border: 0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
        </div>
        <!-- MAPS SECTION END -->
    </main>
</asp:Content>

