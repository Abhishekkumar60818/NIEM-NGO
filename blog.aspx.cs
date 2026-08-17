using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class blog : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            if(!IsPostBack)
            {
                AdminLoginData ad = new AdminLoginData();
                DataSet ds = ad.getDetails("SELECT * FROM blog where category='Success Stories' and status=1 order by id desc");
                rptrSuccess.DataSource = ds;
                rptrSuccess.DataBind();


                DataSet dscase = ad.getDetails("SELECT * FROM blog where category='Case Studies' and status=1 order by id desc");
                rptrCase.DataSource = dscase;
                rptrCase.DataBind();
                
                DataSet dsAll = ad.getDetails("SELECT * FROM blog where status=1 order by id desc");
                rptrInsights.DataSource = dsAll;
                rptrInsights.DataBind();
            }
        }
        catch { }
    }

    protected void btnsearch_Click(object sender, EventArgs e)
    {
        try
        {
            
                AdminLoginData ad = new AdminLoginData();
                DataSet ds = ad.getDetails("SELECT * FROM blog where category='Success Stories' and title like '%"+txtSearch.Text+"%' order by id desc");
                rptrSuccess.DataSource = ds;
                rptrSuccess.DataBind();


                DataSet dscase = ad.getDetails("SELECT * FROM blog where category='Case Studies' and title like '%"+txtSearch.Text+"%' order by id desc");
                rptrCase.DataSource = dscase;
                rptrCase.DataBind();
           
        }
        catch { }
    }
    [WebMethod]
    public static List<BlogData> GetCustomers(string searchs)
    {

        List<BlogData> tmp = new List<BlogData>();
        AdminLoginData ad = new AdminLoginData();
        if (!string.IsNullOrEmpty(searchs))
        {
            DataSet dss = ad.getDetails("SELECT * FROM blog where category='Success Stories' and title like '%" + searchs + "%' and status=1 order by id desc");
            for (int i = 0; i < dss.Tables[0].Rows.Count; i++)
            {
                BlogData rd = new BlogData();
                rd.title = dss.Tables[0].Rows[i]["title"].ToString();
                rd.id = int.Parse(dss.Tables[0].Rows[i]["id"].ToString());
                rd.imagename = dss.Tables[0].Rows[i]["imagename"].ToString();
                tmp.Add(rd);

            }
        }
        else
        {
            DataSet dss = ad.getDetails("SELECT * FROM blog where category='Success Stories' and status=1 order by id desc");
            for (int i = 0; i < dss.Tables[0].Rows.Count; i++)
            {
                BlogData rd = new BlogData();
                rd.title = dss.Tables[0].Rows[i]["title"].ToString();
                rd.id = int.Parse(dss.Tables[0].Rows[i]["id"].ToString());
                rd.imagename = dss.Tables[0].Rows[i]["imagename"].ToString();
                tmp.Add(rd);

            }
        }
        return tmp;

    }
    [WebMethod]
    public static List<BlogData> GetCustomers1(string searchs)
    {

        List<BlogData> tmp = new List<BlogData>();
        AdminLoginData ad = new AdminLoginData();
        if (!string.IsNullOrEmpty(searchs))
        {
            DataSet dss = ad.getDetails("SELECT * FROM blog where category='Case Studies' and title like '%" + searchs + "%' and status=1 order by id desc");
            for (int i = 0; i < dss.Tables[0].Rows.Count; i++)
            {
                BlogData rd = new BlogData();
                rd.title = dss.Tables[0].Rows[i]["title"].ToString();
                rd.id = int.Parse(dss.Tables[0].Rows[i]["id"].ToString());
                rd.imagename = dss.Tables[0].Rows[i]["imagename"].ToString();
                tmp.Add(rd);

            }
        }
        else
        {
            DataSet dss = ad.getDetails("SELECT * FROM blog where category='Case Studies' and status=1 order by id desc");
            for (int i = 0; i < dss.Tables[0].Rows.Count; i++)
            {
                BlogData rd = new BlogData();
                rd.title = dss.Tables[0].Rows[i]["title"].ToString();
                rd.id = int.Parse(dss.Tables[0].Rows[i]["id"].ToString());
                rd.imagename = dss.Tables[0].Rows[i]["imagename"].ToString();
                tmp.Add(rd);

            }
        }
        return tmp;

    }
    [WebMethod]
    public static List<BlogData> GetBlogAll(string searchs)
    {

        List<BlogData> tmp = new List<BlogData>();
        AdminLoginData ad = new AdminLoginData();
        if (!string.IsNullOrEmpty(searchs))
        {
            DataSet dss = ad.getDetails("SELECT * FROM blog where  title like '%" + searchs + "%' and status=1 order by id desc");
            for (int i = 0; i < dss.Tables[0].Rows.Count; i++)
            {
                BlogData rd = new BlogData();
                rd.title = dss.Tables[0].Rows[i]["title"].ToString();
                rd.id = int.Parse(dss.Tables[0].Rows[i]["id"].ToString());
                rd.imagename = dss.Tables[0].Rows[i]["imagename"].ToString();
                tmp.Add(rd);

            }
        }
        else
        {
            DataSet dss = ad.getDetails("SELECT * FROM blog where status=1 order by id desc");
            for (int i = 0; i < dss.Tables[0].Rows.Count; i++)
            {
                BlogData rd = new BlogData();
                rd.title = dss.Tables[0].Rows[i]["title"].ToString();
                rd.id = int.Parse(dss.Tables[0].Rows[i]["id"].ToString());
                rd.imagename = dss.Tables[0].Rows[i]["imagename"].ToString();
                tmp.Add(rd);

            }
        }
        return tmp;

    }
}