<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="mentee.aspx.cs" Inherits="mentee" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <style>
        .ul-checkbox {
            border: 2px solid #0099ce;
            /* Border color set here */
        }


        /* .ul-contact-form textarea{
    padding: clamp(10px, 0.79vw, 15px);
    height: clamp(88px, 9.35vw, 178px);
} */
    </style>
    <main>
        <!-- BREADCRUMBS SECTION START -->
        <section class="ul-breadcrumb ul-section-spacing">
            <div class="ul-container">
                <h2 class="ul-breadcrumb-title">For Mentee</h2>
                <ul class="ul-breadcrumb-nav">
                    <li><a href="index.php">Home</a></li>
                    <li><span class="separator"><i class="flaticon-right"></i></span></li>
                    <li><a href="mentee.php">Mentee</a></li>
                </ul>
            </div>
        </section>
        <!-- BREADCRUMBS SECTION END -->



        <!-- CONTACT SECTION START -->
        <style>
            .form-step {
                display: none;
            }

                .form-step.active {
                    display: block;
                }
        </style>

        <section class="ul-inner-contact ul-section-spacing">
            <div class="ul-section-heading justify-content-center text-center">
                <div>
                    <span class="ul-section-sub-title">Mentee</span>
                    <h2 class="ul-section-title">Dream big and make it happen</h2>
                    <asp:Label ID="lblids" runat="server" Visible="false" ></asp:Label>
                </div>
            </div>

            <div class="ul-inner-contact-container">
                <div class="ul-contact-form ul-form">
                    <!-- STEP 1 -->
                    <div id="pnlStep1" runat="server">
                        <div class="form-step active">
                            <div class="row row-cols-2 row-cols-xxs-1 ul-bs-row">
                                <div class="col-lg-6">
                                    <div class="form-group">
                                        <label for="" class="mb-2">Founder's Name*</label>
                                        <asp:TextBox ID="txtName" runat="server" placeholder="Founder's Name*" required></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-lg-6">
                                    <div class="form-group">
                                        <label for="" class="mb-2">Email Address*</label>
                                        <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" placeholder="Email Address*" required></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-lg-6">
                                    <div class="form-group">
                                        <label for="" class="mb-2">Mobile Number*</label>
                                        <asp:TextBox ID="txtMobile" runat="server" placeholder="Mobile Number*" required></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-lg-6">
                                    <div class="form-group">
                                        <label for="" class="mb-2">Startup Name*</label>
                                        <asp:TextBox ID="txtstartupname" runat="server" placeholder="Startup Name*" required></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-12 text-center mt-3">
                                    <asp:LinkButton ID="lnkbtnNext1" runat="server" Text="Submit" CssClass="ul-btn next-btn" OnClick="lnkbtnNext1_Click" />
                                    <%--<button type="button" class="ul-btn next-btn">Send a message</button>--%>
                                </div>
                                <!-- <div class="col-12 text-center mt-4">
                        <button class="ul-btn next-btn">
                            <i class="flaticon-fast-forward-double-right-arrows-symbol"></i> Send a message
                        </button>
                    </div> -->
                            </div>
                        </div>
                    </div>
                    <div id="pnlStep2" runat="server">
                        <!-- STEP 2 -->
                        <div class="">
                            <div class="row row-cols-2 row-cols-xxs-1 ul-bs-row">
                                <div class="col-lg-6">
                                    <div class="form-group">
                                        <label for="" class="mb-2">Legal Entity Name*</label>
                                        <asp:TextBox ID="txtlegalentityname" runat="server" placeholder="Legal Entity Name*" required></asp:TextBox>
                                    </div>
                                </div>


                                <div class="col-lg-6">
                                    <div class="form-group">
                                        <label for="" class="mb-2">Residential Address*</label>
                                        <asp:TextBox ID="txtresidentialaddress" runat="server" placeholder="Residential Address*" required></asp:TextBox>
                                    </div>
                                </div>

                                <div class="col-lg-6">
                                    <div class="form-group">
                                        <label for="" class="mb-2">Website*</label>
                                        <asp:TextBox ID="txtwebsite" runat="server" placeholder="Website*" required></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-lg-6">
                                    <div class="form-group">
                                        <label for="" class="mb-2">Total Number of Employees*</label>
                                        <asp:TextBox ID="txttotalnumberofemployees" runat="server" TextMode="Number" placeholder="Total Number of Employees*" required></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-lg-6">
                                    <div class="form-group">
                                        <label for="" class="mb-2">Upload Pitch Deck*</label>
                                        <asp:FileUpload ID="fluploadpitchdeck" runat="server" required></asp:FileUpload>
                                    </div>
                                </div>

                                <div class="col-lg-6">
                                    <div class="form-group">
                                        <label for="" class="mb-2">Revenue (in Lakhs)*</label>
                                        <asp:TextBox ID="txtrevenue" runat="server" TextMode="Number" placeholder="Revenue (in Lakhs)*" required></asp:TextBox>
                                    </div>
                                    <p>
                                        Note: <i>For pre-revenue startups, enter NA</i>
                                        <br>
                                        <i>For revenue-generating startups, enter revenue for the last two years as:
                                    FY 2022–23: x lakhs | FY 2023–24: y lakhs</i>
                                    </p>
                                </div>




                                <div class="col-12 text-center mt-3">
                                    <asp:LinkButton ID="lnkbtnNext2" runat="server" Text="Submit" CssClass="ul-btn next-btn" OnClick="lnkbtnNext2_Click" />
                                </div>
                                <!-- <div class="col-12 text-center mt-4">
                        <button  class="ul-btn next-btn" type="button">
                            <i class="flaticon-fast-forward-double-right-arrows-symbol"></i> Send a message
                        </button>
                    </div> -->

                            </div>
                        </div>
                    </div>
                    <div id="pnlStep3" runat="server">
                        <!-- STEP 3 -->
                        <div class="">
                            <div class="row row-cols-2 row-cols-xxs-1 ul-bs-row">
                                <div class="col-12">
                                    <label><b>Please answer the following questions in about 60 words each:</b></label>
                                </div>

                                <div class="col-lg-6">
                                    <div class="form-group">
                                        <label for="" class="mb-2">What inspired you to start a business?**</label>
                                        <asp:TextBox ID="txtwhatinspiredyoutostartabusiness" runat="server" placeholder="What inspired you to start a business?**" required></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-lg-6">
                                    <div class="form-group">
                                        <label for="" class="mb-2">What is your target market?**</label>
                                        <asp:TextBox ID="txtwhatisyourtargetmarket" runat="server" placeholder="What is your target market?**" required></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-lg-6">
                                    <div class="form-group">
                                        <label for="" class="mb-2">How do you create value for your customers?**</label>
                                        <asp:TextBox ID="txthowdoyoucreatevalueforyourcustomers" runat="server" placeholder="How do you create value for your customers?**" required></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-lg-6">
                                    <div class="form-group">
                                        <label for="">What is your sales projection three years from now? Briefly describe your plan to achieve it.**</label>
                                        <asp:TextBox ID="txtsalesprojection" runat="server" placeholder="What is your sales projection three years from now? Briefly describe your plan to achieve it.**" required></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-lg-6">
                                    <div class="form-group">
                                        <label for="" class="mb-2">Why do you think you need mentorship?**</label>
                                        <asp:TextBox ID="txtwhydoyouthinkyouneedmentorship" runat="server" placeholder="Why do you think you need mentorship?**" required></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-lg-6">
                                    <div class="form-group">
                                        <label for="" class="mb-2">What are your expectations from NIEM’s mentors?**</label>
                                        <asp:TextBox ID="txtexpectationsfromniem" runat="server" placeholder="What are your expectations from NIEM’s mentors?**" required></asp:TextBox>
                                    </div>
                                </div>

                                <div class="col-lg-12 mt-4">
                                    <label class="mb-2"><b>Top 3 Current Challenges (select any 3)* </b></label>

                                    <!-- YE SECTION BILKUL WAISA KA WAISA RAKHA GAYA HAI -->
                                    <label for="challenge1" class="ul-checkbox-wrapper">
                                        <input class="chck" type="checkbox" name="challenges" id="challenge1" value="Promotion and Marketing" hidden>
                                        <span class="ul-checkbox"><i class="flaticon-tick"></i></span>
                                        <span class="ul-checkbox-txt">Promotion and Marketing</span>
                                    </label>

                                    <label for="challenge2" class="ul-checkbox-wrapper mt-2">
                                        <input class="chck" type="checkbox" name="challenges" id="challenge2" value="Manpower / Team" hidden>
                                        <span class="ul-checkbox"><i class="flaticon-tick"></i></span>
                                        <span class="ul-checkbox-txt">Manpower / Team</span>
                                    </label>

                                    <label for="challenge3" class="ul-checkbox-wrapper mt-2">
                                        <input class="chck" type="checkbox" name="challenges" id="challenge3" value="Resources – Technological and Physical" hidden>
                                        <span class="ul-checkbox"><i class="flaticon-tick"></i></span>
                                        <span class="ul-checkbox-txt">Resources – Technological and Physical</span>
                                    </label>

                                    <label for="challenge4" class="ul-checkbox-wrapper mt-2">
                                        <input class="chck" type="checkbox" name="challenges" id="challenge4" value="Go-to-Market (GTM) Strategy" hidden>
                                        <span class="ul-checkbox"><i class="flaticon-tick"></i></span>
                                        <span class="ul-checkbox-txt">Go-to-Market (GTM) Strategy</span>
                                    </label>

                                    <label for="challenge5" class="ul-checkbox-wrapper mt-2">
                                        <input class="chck" type="checkbox" name="challenges" id="challenge5" value="Customer Demand" hidden>
                                        <span class="ul-checkbox"><i class="flaticon-tick"></i></span>
                                        <span class="ul-checkbox-txt">Customer Demand</span>
                                    </label>

                                    <label for="challenge6" class="ul-checkbox-wrapper mt-2">
                                        <input class="chck" type="checkbox" name="challenges" id="challenge6" value="Funding" hidden>
                                        <span class="ul-checkbox"><i class="flaticon-tick"></i></span>
                                        <span class="ul-checkbox-txt">Funding</span>
                                    </label>

                                    <label for="challenge7" class="ul-checkbox-wrapper mt-2">
                                        <input class="chck" type="checkbox" name="challenges" id="challenge7" value="Product Development" hidden>
                                        <span class="ul-checkbox"><i class="flaticon-tick"></i></span>
                                        <span class="ul-checkbox-txt">Product Development</span>
                                    </label>

                                    <!-- <label for="challenge8" class="ul-checkbox-wrapper mt-2">
                            <input class="chck" type="checkbox" name="challenges[]" id="challenge8" hidden>
                            <span class="ul-checkbox"><i class="flaticon-tick"></i></span>
                            <span class="ul-checkbox-txt">Other</span>
                        </label> -->
                                    <style>
                                        .ul-checkbox-wrapper {
                                            display: flex;
                                            align-items: center;
                                            margin-top: 4px;
                                            /* mt-2 ka spacing kam kar diya */
                                            gap: 8px;
                                        }

                                        .other-textbox {
                                            display: none;
                                            margin-top: 4px;
                                        }
                                    </style>

                                    <label for="challenge8" class="ul-checkbox-wrapper">
                                        <input class="chck" type="checkbox" name="challenges" id="challenge8" value="Other" hidden>
                                        <span class="ul-checkbox"><i class="flaticon-tick"></i></span>
                                        <span class="ul-checkbox-txt">Other</span>
                                    </label>

                                    <!-- Textbox for Other -->
                                    <input type="text" id="othertextbox" name="othertextbox" class="other-textbox" placeholder="Please specify...">
                                </div>
                                <div class="col-12 text-center mt-4">
                                    <asp:LinkButton ID="btnSubmit" runat="server" Text="Submit" CssClass="ul-btn" OnClick="btnSubmit_Click" />
                                </div>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </section>
        <script>
            const otherCheckbox = document.getElementById("challenge8");
            const otherTextbox = document.getElementById("othertextbox");

            otherCheckbox.addEventListener("change", function () {
                if (this.checked) {
                    otherTextbox.style.display = "block";
                } else {
                    otherTextbox.value = "";
                    otherTextbox.style.display = "none";
                }
            });
        </script>


        <%--<script>
            const steps = document.querySelectorAll(".form-step");
            const nextBtns = document.querySelectorAll(".next-btn");
            let currentStep = 0;

            nextBtns.forEach(btn => {
                btn.addEventListener("click", () => {
                    steps[currentStep].classList.remove("active");
                    currentStep++;
                    if (currentStep < steps.length) {
                        steps[currentStep].classList.add("active");
                    }
                });
            });
        </script>--%>

        <!-- CONTACT SECTION END -->



        <!-- CONTACT SECTION END -->
    </main>
</asp:Content>

