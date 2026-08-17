<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="start_up.aspx.cs" Inherits="start_up" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <style>
    body {
      background-color: white;
      font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
    }
    .content {
      max-width: 1000px;
      margin: 100px auto;
      color: #666;
    }
    .paragraph {
      font-size: 1.25rem;
      font-weight: 500;
      margin-bottom: 2rem;
    }
  </style>

<main>
        <!-- BREADCRUMBS SECTION START -->
        <section class="ul-breadcrumb ul-section-spacing">
            <div class="ul-container">
                <h2 class="ul-breadcrumb-title">For StartUp incubator</h2>
                <ul class="ul-breadcrumb-nav">
                    <li><a href="Default.aspx">Home</a></li>
                    <li><span class="separator"><i class="flaticon-right"></i></span></li>
                    <li><a href="mentor.aspx">Mentor</a></li>
                </ul>
            </div>
        </section>
        <!-- BREADCRUMBS SECTION END -->

        <!-- CONTACT SECTION START -->
  <section class="ul-inner-contact ul-section-spacing">
            <div class="ul-section-heading justify-content-center text-center">
                <div>
                    <span class="ul-section-sub-title">StartUp Incubator</span>
                    <h2 class="ul-section-title">Expression of intrest</h2>
                </div>
            </div>
            <!-- CONTACT SECTION END -->
            
            <div class="ul-inner-contact-container">
                <form action="#" class="ul-contact-form ul-form">
                    <div class="row row-cols-2 row-cols-xxs-1 ul-bs-row">
                        <div class="col-6">
                            <div class="form-group">
                                <input type="text" name="name" id="ul-contact-name" placeholder="Your Name">
                            </div>
                        </div>
                        <div class="col-6">
                            <div class="form-group">
                                <input type="email" name="email" id="ul-contact-email" placeholder="Year of its Inception">
                            </div>
                        </div>
                        <!-- ............................................... -->
                        <div class="col-12">
                            <div class="form-group">
                                <textarea name="message" id="ul-contact-msg" placeholder="Address"></textarea>
                            </div>
                        </div>
                        <!-- .................................................. -->
                        <div class="col-6">
                            <div class="form-group">
                                <input type="text" name="subject" id="ul-contact-subject" placeholder="How many startups are working in your incubator?">
                            </div>
                        </div>
                        <div class="col-6">
                            <div class="form-group">
                                <input type="text" name="subject" id="ul-contact-subject" placeholder="How many graduate Startups">
                            </div>
                        </div>
                        <!-- ................................................ -->
                        <div class="col-12">
                            <div class="form-group">
                                <input type="text" name="subject" id="ul-contact-subject" placeholder="Area in which they are facing challenges">
                            </div>
                        </div>
                        <!-- .................................................-->
                        <div class="col-12">
                            <div class="form-group">
                                <input type="text" name="subject" id="ul-contact-subject" placeholder="Which kind of assitance you are looking for?">
                            </div>
                        </div>
                        <!-- ..........BUTTON.................. -->
                        <div class="col-12 text-center">
                            <button class="ul-btn"><i class="flaticon-fast-forward-double-right-arrows-symbol"></i> Send a message</button>
                        </div>
                    </div>
                </form>
            </div>
        </section>
        <!-- CONTACT SECTION END -->


</div>
        </section>
        <!-- CONTACT SECTION END -->

    </main>
</asp:Content>

