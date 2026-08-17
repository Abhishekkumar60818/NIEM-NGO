using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class admin_resources_admin : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            if (!IsPostBack)
            {

                pnlAdd.Visible = false;
                pnlUpdate.Visible = false;
                pnlView.Visible = true;
                AdminLoginData ad = new AdminLoginData();
                DataSet ds = ad.getDetails("SELECT * FROM resources");
                rptrUser.DataSource = ds;
                rptrUser.DataBind();

                DataSet dsC = ad.getDetails("select * from category where status=1");
                ddlCategory.DataSource = dsC;
                ddlCategory.DataTextField = "name";
                ddlCategory.DataValueField = "id";
                ddlCategory.DataBind();

                eddlCategory.DataSource = dsC;
                eddlCategory.DataTextField = "name";
                eddlCategory.DataValueField = "id";
                eddlCategory.DataBind();


            }

        }
        catch (Exception ex)
        {
            string msg = ex.Message;
            msg = msg.Replace("\r", string.Empty);
            msg = msg.Replace("\n", string.Empty);
            ScriptManager.RegisterClientScriptBlock(this.Page, this.Page.GetType(), "script", "<script type='text/javascript'>$( document ).ready(function() {  document.getElementById('lableid').innerHTML = '" + msg.Trim() + "';$('#alert-modal').modal('show');});</script>", false);
        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {

            ResourcesData ad = new ResourcesData();
            var timeZoneInfo = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
            var now = TimeZoneInfo.ConvertTimeFromUtc(DateTime.UtcNow, timeZoneInfo);
            //DateTime dt = DateTime.ParseExact(now.ToString(), "dd/MM/yyyy", CultureInfo.InvariantCulture);
            //  string dddate = dt.ToString("yyyy-MM-dd");
            //if (flImage.HasFile)
            //{
            //    string tcode = "NIEM_resources_Banner" + now.ToString("yyyy-MM-dd HH-mm-ss");
            //    tcode = tcode.Replace(':', '-');
            //    FileInfo photo = new FileInfo(flImage.FileName);
            //    string ext = photo.Extension;
            //    ImgReSize rmg = new ImgReSize();
            //    flImage.SaveAs(HttpContext.Current.Server.MapPath("~/admin/media/resources/" + tcode + ext));
            //    //rmg.GenerateThumbnails(0.5, flRearPlatePhoto.PostedFile.InputStream, HttpContext.Current.Server.MapPath("~/vehicleimages/" + tcode + ext), 800, 600);
            //    // sd.img1 = tcode + ext;
            //    ad.imagename = tcode + ext;
            //}

            ad.title = txtTitle.Text;
            ad.imagename =txtLink.Text;
           ad.category = ddlCategory.SelectedItem.ToString();
            //string str = CKEditor1.Text;
            //string str1 = Server.HtmlDecode(str);
            //ad.details = str1;

            ad.Save();
            Response.Redirect("resources-admin.aspx");


        }
        catch (Exception ex)
        {
            string msg = ex.Message;
            msg = msg.Replace("\r", string.Empty);
            msg = msg.Replace("\n", string.Empty);
            ScriptManager.RegisterClientScriptBlock(this.Page, this.Page.GetType(), "script", "<script type='text/javascript'>$( document ).ready(function() {  document.getElementById('lableid').innerHTML = '" + msg.Trim() + "';$('#alert-modal').modal('show');});</script>", false);
        }
    }



    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        try
        {
            var timeZoneInfo = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
            var now = TimeZoneInfo.ConvertTimeFromUtc(DateTime.UtcNow, timeZoneInfo);
            ResourcesData ad = new ResourcesData();
            //if (eflImage.HasFile)
            //{
            //    string tcode = "NIEM_resources_Banner" + now.ToString("yyyy-MM-dd HH-mm-ss");
            //    tcode = tcode.Replace(':', '-');
            //    FileInfo photo = new FileInfo(eflImage.FileName);
            //    string ext = photo.Extension;
            //    ImgReSize rmg = new ImgReSize();
            //    eflImage.SaveAs(HttpContext.Current.Server.MapPath("~/admin/media/resources/" + tcode + ext));
            //    //rmg.GenerateThumbnails(0.5, flRearPlatePhoto.PostedFile.InputStream, HttpContext.Current.Server.MapPath("~/vehicleimages/" + tcode + ext), 800, 600);
            //    // sd.img1 = tcode + ext;
            //    ad.imagename = tcode + ext;
            //}
            //else
            //{
            //    ResourcesData ada = new ResourcesData(int.Parse(lblId.Text));
            //    ad.imagename = ada.imagename;
            //}
            ad.category = eddlCategory.SelectedItem.ToString();
            ad.title = etxtTitle.Text;
            ad.imagename =etxtLink.Text;
            // string str = eCKEditor1.Text;
            //string str1 = Server.HtmlDecode(str);
            //ad.details = str1;
            ad.update(int.Parse(lblId.Text));
            Response.Redirect("resources-admin.aspx");

        }
        catch (Exception ex)
        {
            string msg = ex.Message;
            msg = msg.Replace("\r", string.Empty);
            msg = msg.Replace("\n", string.Empty);
            ScriptManager.RegisterClientScriptBlock(this.Page, this.Page.GetType(), "script", "<script type='text/javascript'>$( document ).ready(function() {  document.getElementById('lableid').innerHTML = '" + msg.Trim() + "';$('#alert-modal').modal('show');});</script>", false);
        }
    }

    protected void lnkbtnAdd_Click(object sender, EventArgs e)
    {
        pnlAdd.Visible = true;
        pnlUpdate.Visible = false;
        pnlView.Visible = false;
    }

    protected void rptrUser_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        try
        {
            int ids = int.Parse(e.CommandArgument.ToString());
            string comm = e.CommandName;
            lblId.Text = ids.ToString();
            if (comm == "edit")
            {
                //  StoreData ad = new StoreData(ids);
                //  etxtName.Text = ad.name;
                ResourcesData sd = new ResourcesData(ids);
                etxtTitle.Text = sd.title;
                etxtLink.Text=sd.imagename;
                //eCKEditor1.Text = sd.details;
                if (!string.IsNullOrEmpty(sd.category))
                {
                    eddlCategory.ClearSelection();
                    eddlCategory.Items.FindByText(sd.category).Selected = true;
                }

                pnlAdd.Visible = false;
                pnlUpdate.Visible = true;
                pnlView.Visible = false;
            }
            else if (comm == "delete")
            {
                AdminLoginData ad = new AdminLoginData();
                DataSet ds = ad.getDetails("update resources set status=0 where id=" + ids);
                Response.Redirect("resources-admin.aspx");
            }
            else if (comm == "unblock")
            {
                AdminLoginData ad = new AdminLoginData();
                DataSet ds = ad.getDetails("update resources set status=1 where id=" + ids);
                Response.Redirect("resources-admin.aspx");
            }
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