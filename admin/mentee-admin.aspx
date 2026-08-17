<%@ Page Title="" Language="C#" MasterPageFile="~/admin/MasterPage.master" AutoEventWireup="true" CodeFile="mentee-admin.aspx.cs" Inherits="admin_mentee_admin" %>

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
                        <li class="breadcrumb-item active" aria-current="page">Mentee</li>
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
                                                <th>Founder's Name</th>
                                                <th>Email Address</th>
                                                <th>Mobile Number</th>
                                               <th>Startup Name</th>
                                               <th>Legal Entity Name</th>
                                               <th>Residential Address</th>
                                               <th>Website</th>
                                               <th>Total Number of Employees</th>
                                               <th>Pitch Deck</th>
                                               <th>Revenue (in Lakhs)</th>
                                               <th>What inspired you to start a business?</th>
                                               <th>What is your target market?</th>
                                               <th>How do you create value for your customers?</th>
                                               <th>What is your sales projection three years from now? Briefly describe your plan to achieve it.</th>
                                               <th>Why do you think you need mentorship?</th>
                                               <th>What are your expectations from NIEM’s mentors?</th>
                                               <th>Top 3 Current Challenges (select any 3)</th>
                                                <th>Delete</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <asp:Repeater ID="rptrUser" runat="server" OnItemCommand="rptrUser_ItemCommand">
                                                <itemtemplate>
                                                    <tr>
                                                        <td class="table-plus"><%# Container.ItemIndex +1 %></td>
                                                        <td><%#Eval("name") %></td>
                                                        <td><%#Eval("email") %></td>
                                                        <td><%#Eval("mobile") %></td>
                                                        <td><%#Eval("startupname") %></td>
                                                        <td><%#Eval("legalentityname") %></td>
                                                        <td><%#Eval("residentialaddress") %></td>
                                                        <td><%#Eval("website") %></td>
                                                        <td><%#Eval("totalnumberofemployees") %></td>
                                                        <td>
                                                              <a href='media/extimg/<%#Eval("uploadpitchdeck")%>' download class="fa fa-download">Download</a>
                                                            </td>
                                                        <td><%#Eval("revenue") %></td>
                                                        <td><%#Eval("whatinspiredyoutostartabusiness") %></td>
                                                        <td><%#Eval("whatisyourtargetmarket") %></td>
                                                        <td><%#Eval("howdoyoucreatevalueforyourcustomers") %></td>
                                                        <td><%#Eval("salesprojection") %></td>
                                                        <td><%#Eval("whydoyouthinkyouneedmentorship") %></td>
                                                        <td><%#Eval("expectationsfromniem") %></td>
                                                        <td><%#Eval("currentchallenges") %></td>
                                                       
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