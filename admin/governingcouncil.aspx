<%@ Page Title="" Language="C#" MasterPageFile="~/admin/MasterPage.master" AutoEventWireup="true" CodeFile="governingcouncil.aspx.cs" Inherits="admin_governingcouncil" %>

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
                        <li class="breadcrumb-item active" aria-current="page">Governing Council</li>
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
                                                    <div class="col-xl-3 col-lg-3 col-md-6 col-sm-6 col-12">
                                                        <div class="mb-3">
                                                            <div class="form-label">Image</div>
                                                            <div class="input-group control-dark">
                                                                <asp:FileUpload ID="flImage" runat="server" required></asp:FileUpload>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-xl-3 col-lg-3 col-md-6 col-sm-6 col-12">
                                                        <div class="mb-3">
                                                            <div class="form-label">Name</div>
                                                            <div class="input-group control-dark">
                                                                <asp:TextBox ID="txtHeading" runat="server" CssClass="form-control" placeholder="Enter Name" required></asp:TextBox>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-xl-3 col-lg-3 col-md-6 col-sm-6 col-12">
                                                        <div class="mb-3">
                                                            <div class="form-label">X Link</div>
                                                            <div class="input-group control-dark">
                                                                <asp:TextBox ID="txtXLink" runat="server" CssClass="form-control" placeholder="Enter X Link" required></asp:TextBox>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-xl-3 col-lg-3 col-md-6 col-sm-6 col-12">
                                                        <div class="mb-3">
                                                            <div class="form-label">Linkedin Link</div>
                                                            <div class="input-group control-dark">
                                                                <asp:TextBox ID="txtLinkedinLink" runat="server" CssClass="form-control" placeholder="Enter Linkedin Link" required></asp:TextBox>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="row gutters">
                                                    <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12">
                                                        <div class="form-label">Answer</div>
                                                    </div>
                                                    <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12">
                                                        <%-- <div class="mb-3">--%>

                                                        <%--<asp:TextBox ID="txtAnswer" TextMode="MultiLine" runat="server" Rows="5" CssClass="form-control" placeholder="Enter Answer" required></asp:TextBox>--%>
                                                        <CKEditor:CKEditorControl ID="CKEditor1" BasePath="/ckeditor/" runat="server"></CKEditor:CKEditorControl>


                                                        <%--</div>--%>
                                                    </div>
                                                </div>
                                                <div class="row gutters">
                                                    <div class="col-xl-4 col-lg-4 col-md-6 col-sm-6 col-12">
                                                        <div class="mb-3">
                                                            <div class="form-label">&nbsp;</div>
                                                            <asp:Button ID="btnSubmit" runat="server" Text="Save" CssClass="btn btn-info" OnClick="btnSubmit_Click" />
                                                            <a href="governingcouncil.aspx" class="btn btn-dark">Back</a>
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
                            <div id="pnlView" runat="server">
                                <div class="row gutters">
                                    <div class="col-xl-4 col-lg-4 col-md-6 col-sm-6 col-12">
                                    </div>
                                    <div class="col-xl-4 col-lg-4 col-md-6 col-sm-6 col-12">
                                    </div>
                                    <div class="col-xl-4 col-lg-4 col-md-6 col-sm-6 col-12">
                                        <div class="mb-3" style="text-align: right">
                                            <asp:LinkButton ID="lnkbtnAdd" runat="server" Text="+ Add" OnClick="lnkbtnAdd_Click" CssClass="btn btn-primary btn-sm scroll-click"></asp:LinkButton>
                                        </div>
                                    </div>
                                </div>

                                <div class="table-responsive  export-table">
                                    <table id="file-datatable" class="table table-bordered text-nowrap key-buttons border-bottom">
                                        <thead>
                                            <tr>
                                                <th>#</th>
                                                <th>Image</th>
                                                <th>Name</th>
                                                <th>Status</th>
                                                <th>Block/Unblock</th>
                                                <th>Edit</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <asp:Repeater ID="rptrUser" runat="server" OnItemCommand="rptrUser_ItemCommand">
                                                <ItemTemplate>
                                                    <tr>
                                                        <td class="table-plus"><%# Container.ItemIndex +1 %></td>

                                                        <td>

                                                            <a href='media/governingcouncil/<%#Eval("imagename")%>' download>
                                                                <img height="70px" src='<%# "media/governingcouncil/"+Eval("imagename") %>'
                                                                    width="70px" />
                                                            </a>

                                                        </td>
                                                        <td><%#Eval("name") %></td>
                                                        <td>
                                                            <asp:PlaceHolder ID="PlaceHolder1" runat="server" Visible='<%#Eval("status").ToString() =="1"  %>'>
                                                                <label style="color: green;">Active</label>
                                                            </asp:PlaceHolder>
                                                            <asp:PlaceHolder ID="PlaceHolder3" runat="server" Visible='<%#Eval("status").ToString() =="0"  %>'>
                                                                <label style="color: red;">Inactive</label>
                                                            </asp:PlaceHolder>

                                                        </td>
                                                        <td>
                                                            <asp:PlaceHolder ID="PlaceHolder2" runat="server" Visible='<%#Eval("status").ToString() =="1"  %>'>
                                                                <asp:LinkButton ID="lnkRemove" runat="server" CssClass="btn btn-warning btn-sm" Text=" Inactivate" CommandArgument='<%#Eval("id") %>' CommandName="delete"></asp:LinkButton>
                                                            </asp:PlaceHolder>
                                                            <asp:PlaceHolder ID="PlaceHolder4" runat="server" Visible='<%#Eval("status").ToString() =="0"  %>'>
                                                                <asp:LinkButton ID="LinkButton1" runat="server" CssClass="btn btn-danger btn-sm" Text=" Activate" CommandArgument='<%#Eval("id") %>' CommandName="unblock"></asp:LinkButton>
                                                            </asp:PlaceHolder>
                                                        </td>
                                                        <td>
                                                            <asp:LinkButton ID="lnkUpdate" runat="server" CssClass="btn btn-success btn-sm" Text=" Edit" CommandArgument='<%#Eval("id") %>' CommandName="edit"></asp:LinkButton>
                                                        </td>
                                                    </tr>
                                                </ItemTemplate>
                                            </asp:Repeater>

                                        </tbody>
                                    </table>
                                </div>

                            </div>
                            <div id="pnlUpdate" runat="server">
                                <div class="row gutters">

                                    <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12">
                                        <div class="card card gradient-dark-grey">
                                            <div class="card-body">
                                                <div class="row gutters">
                                                    <div class="col-xl-3 col-lg-3 col-md-6 col-sm-6 col-12">
                                                        <div class="mb-3">
                                                            <div class="form-label">Image</div>
                                                            <div class="input-group control-dark">
                                                                <asp:FileUpload ID="eflImage" runat="server" ></asp:FileUpload>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-xl-3 col-lg-3 col-md-6 col-sm-6 col-12">
                                                        <div class="mb-3">
                                                            <div class="form-label">Name</div>
                                                            <div class="input-group control-dark">
                                                                <asp:TextBox ID="etxtHeading" runat="server" CssClass="form-control" placeholder="Enter Name" required></asp:TextBox>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-xl-3 col-lg-3 col-md-6 col-sm-6 col-12">
                                                        <div class="mb-3">
                                                            <div class="form-label">X Link</div>
                                                            <div class="input-group control-dark">
                                                                <asp:TextBox ID="etxtXLink" runat="server" CssClass="form-control" placeholder="Enter X Link" required></asp:TextBox>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-xl-3 col-lg-3 col-md-6 col-sm-6 col-12">
                                                        <div class="mb-3">
                                                            <div class="form-label">Linkedin Link</div>
                                                            <div class="input-group control-dark">
                                                                <asp:TextBox ID="etxtLinkedinLink" runat="server" CssClass="form-control" placeholder="Enter Linkedin Link" required></asp:TextBox>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="row gutters">
                                                    <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12">
                                                        <div class="form-label">Answer</div>
                                                    </div>
                                                    <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12">
                                                        <%-- <div class="mb-3">--%>

                                                        <%--<asp:TextBox ID="txtAnswer" TextMode="MultiLine" runat="server" Rows="5" CssClass="form-control" placeholder="Enter Answer" required></asp:TextBox>--%>
                                                        <CKEditor:CKEditorControl ID="eCKEditor1" BasePath="/ckeditor/" runat="server"></CKEditor:CKEditorControl>


                                                        <%--</div>--%>
                                                    </div>
                                                </div>
                                                <div class="row gutters">
                                                    <div class="col-xl-4 col-lg-4 col-md-6 col-sm-6 col-12">
                                                        <div class="mb-3">
                                                            <div class="form-label">&nbsp;</div>
                                                            <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="btn btn-info" OnClick="btnUpdate_Click" />
                                                            <a href="governingcouncil.aspx" class="btn btn-dark">Back</a>
                                                        </div>
                                                    </div>
                                                    <div class="col-xl-4 col-lg-4 col-md-6 col-sm-6 col-12">
                                                        <div class="mb-3">
                                                            <asp:Label ID="lblId" runat="server" Visible="false"></asp:Label>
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
