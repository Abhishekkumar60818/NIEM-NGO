using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class admin_Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

        try
        {
            //System.Threading.Thread.Sleep(25000);
            if (!IsPostBack)
            {

                if (SessionVeriables.IsLogged && SessionVeriables.IsAdmin == "True")
                {
                    Response.Redirect("Dashboard.aspx");
                }

            }
        }
        catch (Exception ex)
        {
            ScriptManager.RegisterClientScriptBlock(Page, Page.GetType(), "myscript", "myFunction();", true);
        }
    }
    protected void btnLogin_Click(object sender, EventArgs e)
    {
        try
        {
            AdminLoginData ad = new AdminLoginData(txtUserName.Text, txtPassword.Text);
            if (ad.HasValue)
            {
                if (ad.status == 1)
                {
                    SessionVeriables.IsAdmin = "True";
                    SessionVeriables.IsLogged = true;
                    SessionVeriables.UserId = ad.id;
                    SessionVeriables.SessionName = ad.role;
                    Response.Redirect("Dashboard.aspx");
                }
                else
                {
                    lblMsg.Text = "* Username Or Password Invalid !!!";
                }
            }
            else
            {
                lblMsg.Text = "User Blocked Contact Admin !!!";
            }
        }
        catch (Exception ex)
        {
            ScriptManager.RegisterClientScriptBlock(Page, Page.GetType(), "myscript", "myFunction();", true);
        }
    }
}