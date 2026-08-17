using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Org.BouncyCastle.Asn1.Ocsp;

public partial class blog_details : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            if (!string.IsNullOrEmpty(Request.QueryString["id"]))
            {
                AdminLoginData ad = new AdminLoginData();
                DataSet ds = ad.getDetails("SELECT * FROM blog where id="+ Request.QueryString["id"]);
                rptr.DataSource = ds;
                rptr.DataBind();

                DataSet dsRecent = ad.getDetails("SELECT * FROM blog order by id desc limit 3");
                rptrRecent.DataSource = dsRecent;
                rptrRecent.DataBind();
            }
            else
            {
                Response.Redirect("blog.aspx");
            }
        }
        catch { }
    }
}