<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="mentor.aspx.cs" Inherits="mentor" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
<style>
    /* Normal state */
    .select2-container--default .select2-selection--multiple {
        border: 2px solid var(--ul-gray3);
        border-radius: 8px;
        padding: 6px;
        background-color: var(--ul-gray3);
        min-height: 48px;
        box-shadow: rgba(0, 0, 0, 0.24) 0px 3px 8px;
        transition: all 0.3s ease-in-out;
    }

    /* Focus state */
    .select2-container--default.select2-container--focus .select2-selection--multiple {
        border: 2px solid var(--ul-gray3);
        background-color: var(--ul-gray3);
        box-shadow: rgba(0, 0, 0, 0.24) 0px 3px 8px;
    }
</style>





<main>
    <!-- BREADCRUMBS SECTION START -->
    <section class="ul-breadcrumb ul-section-spacing">
        <div class="ul-container">
            <h2 class="ul-breadcrumb-title">For Mentor</h2>
            <ul class="ul-breadcrumb-nav">
                <li><a href="index.php">Home</a></li>
                <li><span class="separator"><i class="flaticon-right"></i></span></li>
                <li><a href="mentor.php">Mentor</a></li>
            </ul>
        </div>
    </section>
    <!-- BREADCRUMBS SECTION END -->
    <style>
        .pr {
            font-weight: bold;
            text-align: center;
        }
    </style>
    <style>
        .mltdrp {
            padding: 10px 15px !important;
        }
    </style>

    <!-- CONTACT SECTION START -->
    <section class="ul-inner-contact ul-section-spacing">
        <div class="ul-section-heading justify-content-center text-center">
            <div>
                <span class="ul-section-sub-title">Mentor</span>
                <h2 class="ul-section-title">Expression of interest</h2>
            </div>
        </div>
        <!-- ............Paragraph Section...................... -->
        <div class="container content">
            <p class="pr">
                Mentoring is a very noble, philanthropic act where the mentor guides a young person in business drawing form his own wisdom
                and foresight gained through life’s struggles and hardships. It is an opportunity to benefit a young entrepreneur by influencing
                him to think in the right direction and resolve complex problems with clear, logical and strategic thinking.
            </p>
            <p class="pr">
                We support our mentors by offering them access to professional advice and management literature relevant to the mentee’s
                needs in order to ensure a successful and impactful mentoring experience.
            </p>
            <p class="pr">
                We heartily welcome your interest in offering yourself as a mentor and thank you for the same.
            </p>
        </div>
        <!--.............Paragraph section End Here.............  -->

        <style>
            .small-placeholder::placeholder {
                font-size: 12px;
                /* Yahan apni desired font size de sakte ho */
                color: #888;
                /* Optional: placeholder ka color bhi halka kar sakte ho */
                height: 30px !important;
            }
        </style>

        <div class="ul-inner-contact-container">
            <div  class="ul-contact-form ul-form">
                <div class="row row-cols-2 row-cols-xxs-1 ul-bs-row">
                    <div class="col-6">
                        <div class="form-group">
                            <label for="" class="mb-2">Full Name <span style="color:red">*</span></label>
                            <asp:TextBox ID="txtName" runat="server" placeholder="Full Name" required></asp:TextBox>
                         
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="form-group">
                            <label for="" class="mb-2">Mobile Number <span style="color:red">*</span></label>
                            <asp:TextBox ID="txtMobileNumber" runat="server" placeholder="Mobile Number" required></asp:TextBox>
                
                        </div>
                    </div>

                    <div class="col-6">
                        <div class="form-group">
                            <label for="" class="mb-2">Email Address <span style="color:red">*</span></label>
                            <asp:TextBox ID="txtEmail" runat="server" placeholder="Email Address" TextMode="Email" required></asp:TextBox>
                           
                        </div>
                    </div>
                    <!-- ............................................... -->

                    <div class="col-6">
                        <div class="form-group">
                            <label for="" class="mb-2">Educational Qualifications <span style="color:red">*</span></label>
                            <asp:TextBox ID="txtEducation" runat="server" placeholder="Educational Qualifications" required></asp:TextBox>
              
                        </div>
                    </div>
                    <div class="col-12">
                        <div class="form-group">
                            <label for="ul-contact-subject" class="mb-2">Past Entrepreneurial Experience <span style="color:red">*</span></label>
                            <asp:TextBox ID="txtPastExp" CssClass="form-control small-placeholder" runat="server" TextMode="MultiLine" Rows="4" placeholder="Past Entrepreneurial Experience" required></asp:TextBox>

                        </div>
                    </div>
                    <!-- <div class="col-6">
                        <div class="form-group">
                            <label for="" class="mb-2">Past Entrepreneurial Experience</label>
                            <input type="text" name="subject" id="ul-contact-subject" placeholder="Past Entrepreneurial Experience">
                        </div>
                        
                    </div> -->
                    <!-- ................................................... -->
                    <div class="col-6">
                        <div class="form-group">
                            <label for="" class="mb-2">Current location <span style="color:red">*</span></label>
                            <asp:TextBox ID="txtCurrentLocation" runat="server" placeholder="Current location" required></asp:TextBox>
                            
                        </div>
                    </div>


                    <!-- HTML -->
                    <div class="col-6">
                        <div class="form-group mb-2">
                            <label for="" class="mb-2">Area of Expertise (please share in detail) <span style="color:red">*</span></label>

                            <select class="form-select clsnew" name="expertise" id="ul-contact-expertise" multiple="multiple" required>
                                <option value="Business Strategy" class="mltdrp">Business Strategy</option>
                                <option value="Operations Management" class="mltdrp">Operations Management</option>
                                <option value="Product Development" class="mltdrp">Product Development</option>
                                <option value="Technology & Innovation" class="mltdrp">Technology & Innovation</option>
                                <option value="Consumer Marketing" class="mltdrp">Consumer Marketing</option>
                                <option value="B2B Marketing" class="mltdrp">B2B Marketing</option>
                                <option value="Financial Management" class="mltdrp">Financial Management</option>
                                <option value="Others" class="mltdrp">Others (please specify below)</option>
                            </select>
                            <!-- Input field for 'Others' -->
                            <input type="text" id="otherexpertise" name="otherexpertise" class="form-control mt-2" style="display: none;" placeholder="Others (please specify below)">


                        </div>
                    </div>



                    <!-- jQuery Script to Activate Select2 -->

                    <!-- .................................................. -->
                    <!-- <div class="col-12">
                        <div class="form-group">
                            <label for="" class="mb-2">Experience with Startups</label>
                            <input type="text" name="subject" id="ul-contact-subject" placeholder="Experience with Startups">
                        </div>
                    </div> -->

                    <div class="col-12">
                        <div class="form-group">
                            <label for="ul-contact-subject" class="mb-2">Experience with Startups <span style="color:red">*</span></label>
                            <asp:TextBox ID="txtExpWithStartup" runat="server" CssClass="form-control custom-placeholder small-placeholder" TextMode="MultiLine" Rows="4" placeholder="Experience with Startups" required></asp:TextBox>

                        </div>
                    </div>
                    <!-- ................................................ -->
                    <div class="col-12">
                        <div class="form-group">
                            <!-- <label for="" class="mb-2">What motivates you to become a mentor?</label>
                            <input type="text" name="subject" id="ul-contact-subject" placeholder="What motivates you to become a mentor?"> -->
                            <label for="" class="mb-2">What motivates you to become a mentor? <span style="color:red">*</span></label>
                            <asp:TextBox ID="txtMotivate" TextMode="MultiLine" Rows="4" runat="server" placeholder="What motivates you to become a mentor?" CssClass="form-control custom-placeholder small-placeholder" required></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-12">
                        <div class="form-group">
                            <label for="" class="mb-2">How many hours can you dedicate to mentorship per month? <span style="color:red">*</span></label>
                            <asp:TextBox ID="txthours" runat="server" TextMode="MultiLine" Rows="4" placeholder="How many hours can you dedicate to mentorship per month?" required></asp:TextBox>
                          
                        </div>
                    </div>
                    <!-- ..........BUTTON.................. -->
                    <div class="col-12 text-center">
                        <asp:LinkButton ID="btnSubmit" runat="server" Text="Submit" CssClass="ul-btn" OnClick="btnSubmit_Click" />
                        <%--<button class="ul-btn"><i class="flaticon-fast-forward-double-right-arrows-symbol"></i> Send a message</button>--%>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- CONTACT SECTION END -->


   

</main>

<script>
    $(document).ready(function () {
        $('#ul-contact-expertise').select2({
            placeholder: "Area of Expertise (please share in detail)",
            allowClear: true,
            width: '100%'
        });

        $('#ul-contact-expertise').on('change', function () {
            const selectedValues = $(this).val(); // get selected options

            if (selectedValues && selectedValues.includes("Others")) {
                $('#otherexpertise').show(); // show textbox
            } else {
                $('#otherexpertise').hide().val(''); // hide and clear textbox
            }
        });
    });
</script>
</asp:Content>

