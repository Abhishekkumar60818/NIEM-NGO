using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class admin_MasterPage : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        //System.Threading.Thread.Sleep(25000);
        if (!IsPostBack)
        {
            try
            {
                if (SessionVeriables.IsLogged && SessionVeriables.IsAdmin == "True")
                {
                    //Response.Redirect("Default.aspx");
                }

                else
                {
                    Response.Redirect("Default.aspx");
                }

                AdminLoginData ad = new AdminLoginData(int.Parse(SessionVeriables.UserId.ToString()));
                lblUserName.Text = ad.name;
                
             

            }
            catch (Exception ex)
            {
                string msg = ex.Message;
                msg = msg.Replace("\r", string.Empty);
                msg = msg.Replace("\n", string.Empty);
                ScriptManager.RegisterClientScriptBlock(this.Page, this.Page.GetType(), "script", "<script type='text/javascript'>$( document ).ready(function() {  document.getElementById('lableid').innerHTML = '" + msg.Trim() + "';$('#alert-modal').modal('show');});</script>", false);
            }
        }

    }
}
