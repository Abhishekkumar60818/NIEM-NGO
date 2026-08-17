<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="resources.aspx.cs" Inherits="resources" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <script>
        function myFunction() {
        // alert(document.getElementById("ContentPlaceHolder1_txtSearch").value);
            //document.getElementById('<%= btnsearch.ClientID %>').click();
            //$.ajax({
            //    url: "WebService.asmx/GetData",
            //    type: "POST",
            //    data: { searchs: document.getElementById("ContentPlaceHolder1_txtSearch").value },

            //    success: function (data) {
            //        var abc = data.imagename;
            //        $.each(data.d, function (index, item) {

            //            // repeaterHTML += "<div>" + item.Name + "</div>";
            //           // abc = ' <div class="col wow animate__fadeInUp "><div class="ul-event s_event"><div class="ul-event-img"><img src="admin/media/resources/' + item.imagename + '" alt="Event Image"></div><div class="ul-event-txt"><h3 class="ul-event-title"><a href="javascript:voide(0)">' + item.title + '</a></h3>' + item.details + '</div></div></div>';
            //            $("#rptr").append(' <div class="col wow animate__fadeInUp "><div class="ul-event s_event"><div class="ul-event-img"><img src="admin/media/resources/' + item.imagename + '" alt="Event Image"></div><div class="ul-event-txt"><h3 class="ul-event-title"><a href="javascript:voide(0)">' + item.title + '</a></h3>' + item.details + '</div></div></div>');

            //        });

            //        alert(abc);
            //    },
            //    error: function (xhr, status, error) {
            //        console.log("Error: " + error);
            //    }
            //});
            // alert(document.getElementById("ContentPlaceHolder1_txtSearch").value);
            $.ajax({
                type: "POST",
                url: "resources.aspx/GetCustomers",
                data: '{searchs:"' + document.getElementById("ContentPlaceHolder1_txtSearch").value + '"}',//{ searchs:  document.getElementById("ContentPlaceHolder1_txtSearch").value },
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    var template = $("#dvCustomers").eq(0).clone(true); // Clone the template element
                    // $("#dvCustomers").empty(); // Clear the container
                  //  $("#dvCustomers").eq(0).remove();
                    $("#dvCustomers").html('');
                    var customers = response.d;
                    var dat = '';
                    var dats = '<table class="table table-bordered align-middle"><thead class="table-light"><tr><th scope="col">Sr. No</th><th scope="col">Topic</th><th scope="col">Link</th><th scope="col">Category</th></tr></thead><tbody>';
                    var datsq = '</tbody></table > ';
                   
                    $(customers).each(function (index) {

                        var item = '<tr><td>' + ((parseInt(index)) +1) +'</td><td>' + this.title + '</td><td><a href="' + this.imagename + '" target="_blank">Visit</a></td><td><span class="badge bg-primary">' + this.category +'</span></td></tr>'; // Clone for each customer (create new instance)
                        dat += item;
                        
                       // alert(dat);
                    });
                    $("#dvCustomers").append(dats + dat + datsq)
                    


                   


                },
                failure: function (response) {
                    alert('hiii error');
                },
                error: function (response) {
                    alert('error');
                }
            });
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <style>
        .s_event {
            box-shadow: rgba(0, 0, 0, 0.16) 0px 1px 4px;
        }

        .dd_cls {
            display: flex;
            justify-content: start;
            flex-wrap: wrap;
        }
    </style>
    <asp:ScriptManager ID="scrpt" runat="server">
    </asp:ScriptManager>
    <!-- Search Section -->
    <asp:UpdatePanel ID="updt" runat="server">
        <ContentTemplate>
            <main>
                <!-- BREADCRUMBS SECTION START -->
                <section class="ul-breadcrumb ul-section-spacing">
                    <div class="ul-container">
                        <h2 class="ul-breadcrumb-title">Resources</h2>
                        <ul class="ul-breadcrumb-nav">
                            <li><a href="Default.aspx">Home</a></li>
                            <li><span class="separator"><i class="flaticon-right"></i></span></li>
                            <li><a href="javascript:voide(0)">Resources</a></li>
                        </ul>
                    </div>
                </section>
                <!-- BREADCRUMBS SECTION END -->
                <div class="search-section d-flex justify-content-center align-items-center py-5">
                    <div class="search-box p-4 shadow-lg rounded-4 bg-glass w-100" style="max-width: 900px;">

                        <div class="row g-3 align-items-center">
                            <!-- Search Field -->
                            <div class="col-md-4 text-end">
                                <div class="dropdown">
                                    <asp:DropDownList ID="ddlCategory" runat="server" CssClass="btn btn-primary px-4 rounded-pill" Width="100%"></asp:DropDownList>
                                </div>
                            </div>
                            <div class="col-md-8">
                                <div class="input-group">
                                    <span class="input-group-text bg-white border-0"><i class="flaticon-search"></i></span>
                                    <%--<input type="text" class="form-control border-0 shadow-none" placeholder="What are you looking for?">--%>
                                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control border-0 shadow-none" onkeyup="myFunction()" placeholder="What are you looking for?"></asp:TextBox>
                                    <div style="display: none">
                                        <asp:Button ID="btnsearch" runat="server" OnClick="btnsearch_Click" />
                                    </div>
                                </div>
                            </div>
                            <!-- Checkbox Dropdown -->
                        </div>
                    </div>
                </div>
                <!-- Glass Effect Style -->
                <style>
                    .search-section {
                        background: linear-gradient(135deg, #a2d4ec, #ffffff);
                        min-height: 300px;
                    }

                    .bg-glass {
                        background: rgba(255, 255, 255, 0.25);
                        backdrop-filter: blur(12px);
                        -webkit-backdrop-filter: blur(12px);
                        border: 1px solid rgba(255, 255, 255, 0.3);
                    }

                    .input-group input::placeholder {
                        color: #888;
                        font-style: italic;
                    }

                    .dropdown-menu {
                        max-height: 250px;
                        overflow-y: auto;
                    }
                </style>
                <section class="ul-section-spacing pt-0" style="margin-top: 50px;">
                    <div class="ul-container">
                        <!-- events -->
                        <div class="ul-events-wrapper">
                            <%-- <div class="row ul-bs-row row-cols-lg-2 row-cols-1 mycls" id="dvCustomers">
                                <asp:Repeater ID="rptr" runat="server">
                                    <ItemTemplate>
                                        <div class="col wow animate__fadeInUp ">
                                            <div class="ul-event s_event">
                                                <div class="ul-event-img">
                                                    <img class="city" src='admin/media/resources/<%#Eval("imagename")%>' alt="Event Image">
                                                </div>
                                                <div class="ul-event-txt">
                                                    <h3 class="ul-event-title"><a href="javascript:voide(0)" class="title"><%#Eval("title") %>
                                                    </a></h3>
                                                    <p class="details"><%#Eval("category") %></p>
                                                </div>
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>

                            </div>--%>
                            <div class="container my-5">
                                <h4 class="mb-4">Resources</h4>
                                <div class="table-responsive" id="dvCustomers">
                                  
                                        <table class="table table-bordered align-middle">
                                            <thead class="table-light">
                                                <tr>
                                                    <th scope="col">Sr. No</th>
                                                    <th scope="col">Topic</th>
                                                    <th scope="col">Link</th>
                                                    <th scope="col">Category</th>
                                                </tr>
                                            </thead>
                                            <tbody>

                                                <asp:Repeater ID="rptrRes" runat="server">
                                                    <ItemTemplate>
                                                        <tr>
                                                            <td class=""><%# Container.ItemIndex +1 %></td>
                                                            <td class="title"><%#Eval("title") %></td>
                                                            <td class="link"><a href='<%#Eval("imagename")%>' target="_blank">Visit</a></td>
                                                            <td class="category"><span class="badge bg-primary"><%#Eval("category") %></span></td>
                                                        </tr>
                                                    </ItemTemplate>
                                                </asp:Repeater>

                                            </tbody>
                                        </table>
                                   
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
            </main>
        </ContentTemplate>
    </asp:UpdatePanel>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>

