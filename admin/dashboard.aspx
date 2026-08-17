<%@ Page Title="" Language="C#" MasterPageFile="~/admin/MasterPage.master" AutoEventWireup="true" CodeFile="dashboard.aspx.cs" Inherits="admin_dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .mtbtn {
            color: #fff;
            background-color: #002120;
            border-color: #e27f9f;
            font-weight: bold;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content app-content">

        <!-- container -->
        <div class="main-container container-fluid">

            <!-- breadcrumb -->
            <div class="breadcrumb-header justify-content-between">
                <div class="left-content">
                    <span class="main-content-title mg-b-0 mg-b-lg-1">DASHBOARD</span>
                </div>
                <div class="justify-content-center mt-2">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item tx-15"><a href="javascript:void(0);">Dashboard</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Home</li>
                    </ol>
                </div>
            </div>
            <!-- /breadcrumb -->
            <!-- row -->
            <asp:Panel ID="pnlAdmin" runat="server">
                <div class="row">
                    <div class="col-xxl-12 col-xl-12 col-lg-12 col-md-12 col-sm-12">
                        <div class="row">
                            <div class="col-xl-12 col-lg-12 col-md-12 col-xs-12">
                                <div class="card">
                                    <div class="card-body">
                                        <div class="row">
                                            <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12">
                                                <div class="text-justified align-items-center">
                                                    <h3 class="text-dark font-weight-semibold mb-2 mt-0">Hi
                                                        <asp:Label ID="lblAdminName" runat="server"></asp:Label>
                                                        , Welcome To <span class="text-primary"> NIEM</span></h3>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="col-xl-4 col-lg-12 col-md-6 col-xs-12">
                                <div class="card sales-card">
                                    <div class="row">
                                        <div class="col-12">
                                            <div class="ps-4 pt-4 pe-3 pb-4" style="background: linear-gradient(45deg, #00ceda 0%, #fa7799 100%);">
                                                <div class="">
                                                    <h5 style="color: #fff; font-weight: bold">Contact Us</h5>
                                                </div>
                                                <div class="pb-0 mt-0">
                                                    <div class="d-flex">
                                                        <h3 style="color: #fff; font-weight: bold">
                                                            <asp:Label ID="lblContactUs" runat="server" Text="0"></asp:Label></h3>
                                                    </div>
                                                    <a href="contact-us.aspx" class="btn btn-sm btn-primary mb-3 shadow mtbtn">View Details</a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-xl-4 col-lg-12 col-md-6 col-xs-12">
                                <div class="card sales-card">
                                    <div class="row">
                                        <div class="col-12">
                                            <div class="ps-4 pt-4 pe-3 pb-4" style="background: linear-gradient(45deg, #00ceda 0%, #fa7799 100%);">
                                                <div class="">
                                                    <h5 style="color: #fff; font-weight: bold">Mentor</h5>
                                                </div>
                                                <div class="pb-0 mt-0">
                                                    <div class="d-flex">
                                                        <h3 style="color: #fff; font-weight: bold">
                                                            <asp:Label ID="lblMentors" runat="server" Text="0"></asp:Label></h3>
                                                    </div>
                                                    <a href="mentors-admin.aspx" class="btn btn-sm btn-primary mb-3 shadow mtbtn">View Details</a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-xl-4 col-lg-12 col-md-6 col-xs-12">
                                <div class="card sales-card">
                                    <div class="row">
                                        <div class="col-12">
                                            <div class="ps-4 pt-4 pe-3 pb-4" style="background: linear-gradient(45deg, #00ceda 0%, #fa7799 100%);">
                                                <div class="">
                                                    <h5 style="color: #fff; font-weight: bold">Mentee</h5>
                                                </div>
                                                <div class="pb-0 mt-0">
                                                    <div class="d-flex">
                                                        <h3 style="color: #fff; font-weight: bold">
                                                            <asp:Label ID="lblMentee" runat="server" Text="0"></asp:Label></h3>
                                                    </div>
                                                    <a href="mentee-admin.aspx" class="btn btn-sm btn-primary mb-3 shadow mtbtn">View Details</a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                        </div>
                    </div>
                    <!-- </div> -->
                </div>
            </asp:Panel>



            <!-- /row closed -->

        </div>
        <!-- /Container -->
    </div>
</asp:Content>
