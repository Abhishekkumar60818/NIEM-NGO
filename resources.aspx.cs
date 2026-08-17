using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using DocumentFormat.OpenXml.Vml;
using iTextSharp.text.rtf.parser.properties;

public partial class resources : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            if (!IsPostBack)
            {
                AdminLoginData ad = new AdminLoginData();
                DataSet ds = ad.getDetails("SELECT * FROM resources where status=1 order by id desc");
               // rptr.DataSource = ds;
               // rptr.DataBind();
                rptrRes.DataSource = ds;
                rptrRes.DataBind();

                DataSet dsC = ad.getDetails("select * from category where status=1");
                ddlCategory.DataSource = dsC;
                ddlCategory.DataTextField = "name";
                ddlCategory.DataValueField = "id";
                ddlCategory.DataBind();
                ddlCategory.Items.Insert(0, "All Category");
                ddlCategory.SelectedIndex = 0;
            }
           
        }
        catch { }
    }
   
    protected void txtSearch_TextChanged(object sender, EventArgs e)
    {
        try
        {
            //if (ddlCategory.SelectedItem.ToString() == "All Category")
            //{
            //    rptr.DataSource = null;
            //    rptr.DataBind();
            //    AdminLoginData ad = new AdminLoginData();
            //    DataSet dss = ad.getDetails("SELECT * FROM resources where status=1 and title like '%" + txtSearch.Text + "%' order by id desc");
            //    rptr.DataSource = dss;
            //    rptr.DataBind();
            //}
            //else
            //{
            //    rptr.DataSource = null;
            //    rptr.DataBind();
            //    AdminLoginData ad = new AdminLoginData();
            //    DataSet dss = ad.getDetails("SELECT * FROM resources where status=1 and title like '%" + txtSearch.Text + "%' and category='"+ ddlCategory.SelectedItem.ToString() + "' order by id desc");
            //    rptr.DataSource = dss;
            //    rptr.DataBind();
            //}
            
        }
        catch { }
    }

    [WebMethod]
    public static List<ResourcesData> GetCustomers(string searchs)
    {

        List<ResourcesData> tmp = new List<ResourcesData>();
        AdminLoginData ad = new AdminLoginData();
        if (!string.IsNullOrEmpty(searchs))
        {
            DataSet dss = ad.getDetails("SELECT * FROM resources where status=1 and title like '%" + searchs + "%' order by id desc");
            for (int i = 0; i < dss.Tables[0].Rows.Count; i++)
            {
                ResourcesData rd = new ResourcesData();
                rd.title = dss.Tables[0].Rows[i]["title"].ToString();
                //rd.details = dss.Tables[0].Rows[i]["details"].ToString();
                rd.imagename = dss.Tables[0].Rows[i]["imagename"].ToString();
                rd.category = dss.Tables[0].Rows[i]["category"].ToString();
                tmp.Add(rd);

            }
        }
        else
        {
            DataSet dss = ad.getDetails("SELECT * FROM resources where status=1  order by id desc");
            for (int i = 0; i < dss.Tables[0].Rows.Count; i++)
            {
                ResourcesData rd = new ResourcesData();
                rd.title = dss.Tables[0].Rows[i]["title"].ToString();
               // rd.details = dss.Tables[0].Rows[i]["details"].ToString();
                rd.imagename = dss.Tables[0].Rows[i]["imagename"].ToString();
                rd.category = dss.Tables[0].Rows[i]["category"].ToString();

                tmp.Add(rd);

            }
        }
        return tmp;

    }

    protected void btnsearch_Click(object sender, EventArgs e)
    {
        //if (ddlCategory.SelectedItem.ToString() == "All Category")
        //{
        //    string abc = txtSearch.Text;
        //    rptr.DataSource = null;
        //    rptr.DataBind();
        //    AdminLoginData ad = new AdminLoginData();
        //    DataSet dss = ad.getDetails("SELECT * FROM resources where status=1 and title like '%" + txtSearch.Text + "%' order by id desc");
        //    rptr.DataSource = dss;
        //    rptr.DataBind();

        //    var position = txtSearch.Text.IndexOf(txtSearch.Text) + txtSearch.Text.Length + 1;
        //    var script = String.Format("setCursorPosition('{0}',{1});", txtSearch.ClientID, position);
        //    ClientScript.RegisterStartupScript(GetType(), "CursorScript", script, true);
        //}
        //else
        //{
        //    string abc = txtSearch.Text;
        //    rptr.DataSource = null;
        //    rptr.DataBind();
        //    AdminLoginData ad = new AdminLoginData();
        //    DataSet dss = ad.getDetails("SELECT * FROM resources where status=1 and title like '%" + txtSearch.Text + "%' and category='" + ddlCategory.SelectedItem.ToString() + "' order by id desc");
        //    rptr.DataSource = dss;
        //    rptr.DataBind();

        //    var position = txtSearch.Text.IndexOf(txtSearch.Text) + txtSearch.Text.Length + 1;
        //    var script = String.Format("setCursorPosition('{0}',{1});", txtSearch.ClientID, position);
        //    ClientScript.RegisterStartupScript(GetType(), "CursorScript", script, true);
        //}
    }
}