using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class admin_dashboard : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            AdminLoginData ad = new AdminLoginData(int.Parse(SessionVeriables.UserId.ToString()));
            lblAdminName.Text = ad.name;


        }


        pnlAdmin.Visible = true;


        AdminLoginData ad1 = new AdminLoginData();
        DataSet ds = ad1.getDetails("SELECT (select count(id) from contactus where status=1) as contactus,(select count(id) from mentor where status=1) as mentors,(select count(id) from mentee where status=1) as mentee");
        lblContactUs.Text = ds.Tables[0].Rows[0]["contactus"].ToString();
        lblMentee.Text = ds.Tables[0].Rows[0]["mentee"].ToString();
        lblMentors.Text = ds.Tables[0].Rows[0]["mentors"].ToString();

    }
}