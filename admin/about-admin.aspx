<%@ Page Title="" Language="C#" MasterPageFile="~/admin/MasterPage.master" AutoEventWireup="true" CodeFile="about-admin.aspx.cs" Inherits="admin_about_admin" %>

<%@ Register Assembly="CKEditor.NET" Namespace="CKEditor.NET" TagPrefix="CKEditor" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="ckeditor/ckeditor.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content app-content">

        <!-- container -->
        <div class="main-container container-fluid">

            <!-- breadcrumb -->

            <div class="breadcrumb-header justify-content-between">
                <%--<div class="left-content mt-2">
                    <a class="btn ripple btn-primary" data-bs-target="#Vertically" data-bs-toggle="modal" href=""><i class="fe fe-plus me-2"></i>Add New User</a>
                </div>--%>
                <div class="justify-content-center mt-2">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item tx-15"><a href="Dashboard.aspx">Home</a></li>
                        <li class="breadcrumb-item active" aria-current="page">About Us</li>
                    </ol>
                </div>
            </div>
            <div class="row row-sm">
                <div class="col-lg-12">
                    <div class="card custom-card overflow-hidden">
                        <div class="card-body">

                            <div id="pnlAdd" runat="server">
                                <div class="row gutters">

                                    <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12">
                                        <div class="card card gradient-dark-grey">
                                            <div class="card-body">
                                                <div class="row gutters">

                                                    <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12">
                                                        <div class="mb-3">
                                                            <div class="form-label">Tag Line</div>
                                                            <div class="input-group control-dark">
                                                                <asp:TextBox ID="txtTagLine" runat="server" CssClass="form-control" placeholder="Enter Tag Line" required></asp:TextBox>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="row gutters">

                                                    <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12">
                                                        <div class="mb-3">
                                                            <div class="form-label">Short About Us</div>
                                                            <div class="input-group control-dark">
                                                                <asp:TextBox ID="txtShortAboutUs" runat="server" CssClass="form-control" placeholder="Enter Short About Us" required></asp:TextBox>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="row gutters">
                                                    <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12">
                                                        <div class="form-label">About Us</div>
                                                    </div>
                                                    <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12">
                                                        <%-- <div class="mb-3">--%>

                                                        <%--<asp:TextBox ID="txtAnswer" TextMode="MultiLine" runat="server" Rows="5" CssClass="form-control" placeholder="Enter Answer" required></asp:TextBox>--%>
                                                        <CKEditor:CKEditorControl ID="CKEditor1" BasePath="/ckeditor/" runat="server"></CKEditor:CKEditorControl>


                                                        <%--</div>--%>
                                                    </div>
                                                </div>
                                                <div class="row gutters">

                                                    <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12">
                                                        <div class="mb-3">
                                                            <div class="form-label">Short Mission</div>
                                                            <div class="input-group control-dark">
                                                                <asp:TextBox ID="txtShortMission" runat="server" CssClass="form-control" placeholder="Enter Short Mission" required></asp:TextBox>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="row gutters">
                                                    <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12">
                                                        <div class="form-label">Mission</div>
                                                    </div>
                                                    <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12">
                                                        <%-- <div class="mb-3">--%>

                                                        <%--<asp:TextBox ID="txtAnswer" TextMode="MultiLine" runat="server" Rows="5" CssClass="form-control" placeholder="Enter Answer" required></asp:TextBox>--%>
                                                        <CKEditor:CKEditorControl ID="txtMission" BasePath="/ckeditor/" runat="server"></CKEditor:CKEditorControl>


                                                        <%--</div>--%>
                                                    </div>
                                                </div>
                                                <div class="row gutters">

                                                    <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12">
                                                        <div class="mb-3">
                                                            <div class="form-label">Short Vision</div>
                                                            <div class="input-group control-dark">
                                                                <asp:TextBox ID="txtShortVision" runat="server" CssClass="form-control" placeholder="Enter Short Vision" required></asp:TextBox>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="row gutters">
                                                    <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12">
                                                        <div class="form-label">Vision</div>
                                                    </div>
                                                    <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12">
                                                        <%-- <div class="mb-3">--%>

                                                        <%--<asp:TextBox ID="txtAnswer" TextMode="MultiLine" runat="server" Rows="5" CssClass="form-control" placeholder="Enter Answer" required></asp:TextBox>--%>
                                                        <CKEditor:CKEditorControl ID="txtVision" BasePath="/ckeditor/" runat="server"></CKEditor:CKEditorControl>


                                                        <%--</div>--%>
                                                    </div>
                                                </div>
                                                <div class="row gutters">
                                                    <div class="col-xl-3 col-lg-3 col-md-6 col-sm-6 col-12">
                                                        <div class="mb-3">
                                                            <div class="form-label">About Us Image</div>
                                                            <div class="input-group control-dark">
                                                                <asp:FileUpload ID="flAboutImage" runat="server" ></asp:FileUpload>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-xl-3 col-lg-3 col-md-6 col-sm-6 col-12">
                                                        <div class="mb-3">
                                                            <div class="form-label">Mission Image</div>
                                                            <div class="input-group control-dark">
                                                                <asp:FileUpload ID="flMissionImage" runat="server" ></asp:FileUpload>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-xl-3 col-lg-3 col-md-6 col-sm-6 col-12">
                                                        <div class="mb-3">
                                                            <div class="form-label">Vision Image</div>
                                                            <div class="input-group control-dark">
                                                                <asp:FileUpload ID="flVisionImage" runat="server" ></asp:FileUpload>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-xl-3 col-lg-3 col-md-6 col-sm-6 col-12">
                                                        <div class="mb-3">
                                                            <div class="form-label">Exp. Year</div>
                                                            <div class="input-group control-dark">
                                                                <asp:TextBox ID="txtExpYear" runat="server" CssClass="form-control" placeholder="Enter Exp. Year" required></asp:TextBox>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="row gutters">
                                                    <div class="col-xl-4 col-lg-4 col-md-6 col-sm-6 col-12">
                                                        <div class="mb-3">
                                                            <div class="form-label">&nbsp;</div>
                                                            <asp:Button ID="btnSubmit" runat="server" Text="Save" CssClass="btn btn-info" OnClick="btnSubmit_Click" />
                                                            <a href="our-concept-admin.aspx" class="btn btn-dark">Back</a>
                                                        </div>
                                                    </div>
                                                    <div class="col-xl-4 col-lg-4 col-md-6 col-sm-6 col-12">
                                                        <div class="mb-3">
                                                            <asp:Label ID="lblMsg" runat="server"></asp:Label>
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
                <!-- End Row -->
            </div>
            <!-- Container closed -->
        </div>
    </div>
</asp:Content>
