using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class about : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

        AdminLoginData ad = new AdminLoginData();
        DataSet dsAbout = ad.getDetails("SELECT * FROM about where status=1 order by id ");
        rptrAbout.DataSource = dsAbout;
        rptrAbout.DataBind();
    }
}