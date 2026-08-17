using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class governing_council : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        AdminLoginData ad = new AdminLoginData();
        DataSet ds = ad.getDetails("SELECT * FROM governing_council where status=1 order by id ");
        rptrGover.DataSource = ds;
        rptrGover.DataBind();
    }
}