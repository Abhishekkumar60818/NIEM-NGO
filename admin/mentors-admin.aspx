<%@ Page Title="" Language="C#" MasterPageFile="~/admin/MasterPage.master" AutoEventWireup="true" CodeFile="mentors-admin.aspx.cs" Inherits="admin_mentors_admin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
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
                        <li class="breadcrumb-item active" aria-current="page">Mentors</li>
                    </ol>
                </div>
            </div>
            <div class="row row-sm">
                <div class="col-lg-12">
                    <div class="card custom-card overflow-hidden">
                        <div class="card-body">


                            <div id="pnlView" runat="server">


                                <div class="table-responsive  export-table">
                                    <table id="file-datatable" class="table table-bordered text-nowrap key-buttons border-bottom">
                                        <thead>
                                            <tr>
                                                <th>#</th>
                                                <th>Full Name</th>
                                                <th>Mobile Number</th>
                                                <th>Email Address</th>
                                                <th>Educational Qualifications</th>
                                                <th>Past Entrepreneurial Experience</th>
                                                <th>Current location</th>
                                                <th>Area of Expertise (please share in detail)</th>
                                                <th>Experience with Startups</th>
                                                <th>What motivates you to become a mentor?</th>
                                                <th>How many hours can you dedicate to mentorship per month?</th>
                                                <th>Delete</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <asp:Repeater ID="rptrUser" runat="server" OnItemCommand="rptrUser_ItemCommand">
                                                <itemtemplate>
                                                    <tr>
                                                        <td class="table-plus"><%# Container.ItemIndex +1 %></td>
                                                        <td><%#Eval("name") %></td>
                                                        <td><%#Eval("mobile") %></td>
                                                        <td><%#Eval("email") %></td>
                                                        <td><%#Eval("education") %></td>
                                                        <td><%#Eval("pastexp") %></td>
                                                        <td><%#Eval("currentlocation") %></td>
                                                        <td><%#Eval("areaexp") %></td>
                                                        <td><%#Eval("expwithstartup") %></td>
                                                        <td><%#Eval("whatsmoticate") %></td>
                                                        <td><%#Eval("hourspermonth") %></td>
                                                        <td>
                                                            <asp:LinkButton ID="lnkUpdate" runat="server" CssClass="btn btn-danger btn-sm" Text=" Delete" CommandArgument='<%#Eval("id") %>' CommandName="edit"></asp:LinkButton>
                                                        </td>
                                                    </tr>
                                                </itemtemplate>
                                            </asp:Repeater>

                                        </tbody>
                                    </table>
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