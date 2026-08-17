<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="admin_Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name='viewport' content='width=device-width, initial-scale=1.0, user-scalable=0' />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <%--<meta name="Description" content="Bootstrap Responsive Admin Web Dashboard HTML5 Template" />
    <meta name="Author" content="Spruko Technologies Private Limited" />
    <meta name="Keywords" content="admin,admin dashboard,admin dashboard template,admin panel template,admin template,admin theme,bootstrap 4 admin template,bootstrap 4 dashboard,bootstrap admin,bootstrap admin dashboard,bootstrap admin panel,bootstrap admin template,bootstrap admin theme,bootstrap dashboard,bootstrap form template,bootstrap panel,bootstrap ui kit,dashboard bootstrap 4,dashboard design,dashboard html,dashboard template,dashboard ui kit,envato templates,flat ui,html,html and css templates,html dashboard template,html5,jquery html,premium,premium quality,sidebar bootstrap 4,template admin bootstrap 4" />--%>

    <!-- TITLE -->
    <title>NIEM</title>

    <!-- FAVICON -->
    <link rel="icon" href="assets/img/brand/favicon.png" type="image/x-icon" />

    <!--- FONT-ICONS CSS -->
    <link href="assets/css/icons.css" rel="stylesheet" />

    <!-- BOOTSTRAP CSS -->
    <link id="style" href="assets/plugins/bootstrap/css/bootstrap.min.css" rel="stylesheet" />

    <!-- STYLE CSS -->
    <link href="assets/css/style.css" rel="stylesheet" />
    <link href="assets/css/style-dark.css" rel="stylesheet" />
    <link href="assets/css/style-transparent.css" rel="stylesheet" />

    <!---SKINMODES CSS -->
    <link href="assets/css/skin-modes.css" rel="stylesheet" />

    <!--- ANIMATIONS CSS -->
    <link href="assets/css/animate.css" rel="stylesheet" />

    <!-- INTERNAL SWITCHER CSS -->
    <link href="assets/switcher/css/switcher.css" rel="stylesheet" />
    <link href="assets/switcher/demo.css" rel="stylesheet" />
    <script>
        function myFunction() {
            var x = document.getElementById("txtPassword");
           
            if (x.type === "password") {
                x.type = "text";
            } else {
                x.type = "password";
            }
        }
    </script>
</head>
<body class="ltr error-page1 bg-primary">
    <div id="global-loader">
        <img src="assets/img/loader.svg" class="loader-img" alt="Loader">
    </div>
    <!-- /GLOBAL-LOADER -->


    <div class="page">
        <form id="form2" runat="server">
            <div class="page-single">
                <div class="container">
                    <div class="row">
                        <div class="col-xl-5 col-lg-6 col-md-8 col-sm-8 col-xs-10 card-sigin-main mx-auto my-auto py-4 justify-content-center">
                            <div class="card-sigin">
                                <!-- Demo content-->
                                <div class="main-card-signin d-md-flex">
                                    <div class="wd-100p">
                                        <div class="d-flex mb-4" style="text-align: center;margin-bottom: 1rem !important;">
                                            
                                                <img src="assets/img/brand/logo.png" class="sign-favicon"  alt="logo" /></a>
                                                <%--<h2>Ashapurna</h2>--%>
                                        </div>
                                        <div class="">
                                            <div class="main-signup-header">
                                                <h2>Welcome</h2>
                                                <h6 class="font-weight-semibold mb-4">Please sign in to continue.</h6>
                                                <div class="panel panel-primary">

                                                    <div class="panel-body tabs-menu-body border-0 p-3">
                                                        <div class="tab-content">
                                                            <div class="tab-pane active" id="tab5">

                                                                <div class="form-group">
                                                                    <label>User Name</label>
                                                                    <asp:TextBox ID="txtUserName" runat="server" CssClass="form-control"></asp:TextBox>
                                                                </div>
                                                                <div class="form-group">

                                                                    <label>Password</label>
                                                                    <i class="fa fa-eye" onclick="myFunction()" style="position: absolute;margin-top: 38px;left: 28px;font-size: 20px;"></i>
                                                                    <%--  <input class="form-control" type="password" asp-for="password" placeholder="Enter your password">--%>
                                                                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" style="padding-left: 40px;"></asp:TextBox>
                                                                    
                                                                </div>
                                                              

                                                                <%--                                                                <input type="submit" value="Sign In" class="btn btn-primary btn-block" role="button" asp-controller="home" asp-action="login">--%>
                                                                <asp:Label ID="lblMsg" runat="server" ForeColor="Red" Font-Bold="true"></asp:Label>
                                                                <asp:LinkButton ID="btnLogin" runat="server" Text="Login" CssClass="btn btn-primary btn-blockn" OnClick="btnLogin_Click" />
                                                            </div>


                                                        </div>
                                                    </div>
                                                </div>


                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </form>
    </div>
    
    <!-- JQUERY JS -->
    <script src="assets/plugins/jquery/jquery.min.js"></script>

    <!-- BOOTSTRAP JS -->
    <script src="assets/plugins/bootstrap/js/popper.min.js"></script>
    <script src="assets/plugins/bootstrap/js/bootstrap.min.js"></script>

    <!-- MOMENT JS -->
    <script src="assets/plugins/moment/moment.js"></script>

    <!-- EVA-ICONS JS -->
    <script src="assets/js/eva-icons.min.js"></script>

    <!-- PERFECT SCROLLBAR JS-->
    <script src="assets/plugins/perfect-scrollbar/perfect-scrollbar.min.js"></script>

    <!-- THEME COLOR JS -->
    <script src="assets/js/themecolor.js"></script>

    <!-- CUSTOM JS -->
    <script src="assets/js/custom.js"></script>

    <!-- SWITCHER JS -->
    <script src="assets/switcher/js/switcher.js"></script>
    <!-- GENERATE-OTP JS -->
    <script src="assets/js/generate-otp.js"></script>
</body>
</html>