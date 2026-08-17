using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class our_concept : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        OurConceptData oc=new
             OurConceptData(1);
        lblDetails.Text=oc.description;
    }
}