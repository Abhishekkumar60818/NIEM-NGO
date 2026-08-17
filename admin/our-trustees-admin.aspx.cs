using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class admin_our_trustees_admin : System.Web.UI.Page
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
                DataSet ds = ad.getDetails("SELECT * FROM trustees");
                rptrUser.DataSource = ds;
                rptrUser.DataBind();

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

            TrusteesData ad = new TrusteesData();
            var timeZoneInfo = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
            var now = TimeZoneInfo.ConvertTimeFromUtc(DateTime.UtcNow, timeZoneInfo);
            //DateTime dt = DateTime.ParseExact(now.ToString(), "dd/MM/yyyy", CultureInfo.InvariantCulture);
            //  string dddate = dt.ToString("yyyy-MM-dd");
            if (flImage.HasFile)
            {
                string tcode = "NIEM_our_trustees_Banner" + now.ToString("yyyy-MM-dd HH-mm-ss");
                tcode = tcode.Replace(':', '-');
                FileInfo photo = new FileInfo(flImage.FileName);
                string ext = photo.Extension;
                ImgReSize rmg = new ImgReSize();
                flImage.SaveAs(HttpContext.Current.Server.MapPath("~/admin/media/governingcouncil/" + tcode + ext));
                //rmg.GenerateThumbnails(0.5, flRearPlatePhoto.PostedFile.InputStream, HttpContext.Current.Server.MapPath("~/vehicleimages/" + tcode + ext), 800, 600);
                // sd.img1 = tcode + ext;
                ad.imagename = tcode + ext;
            }

            ad.name = txtHeading.Text;
            ad.twitter = txtXLink.Text;
            ad.linkdin = txtLinkedinLink.Text;
            string str = CKEditor1.Text;
            string str1 = Server.HtmlDecode(str);
            ad.biodata = str1;

            ad.Save();
            Response.Redirect("our-trustees-admin.aspx");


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
            TrusteesData ad = new TrusteesData();
            if (eflImage.HasFile)
            {
                string tcode = "NIEM_our_trustees_Banner" + now.ToString("yyyy-MM-dd HH-mm-ss");
                tcode = tcode.Replace(':', '-');
                FileInfo photo = new FileInfo(eflImage.FileName);
                string ext = photo.Extension;
                ImgReSize rmg = new ImgReSize();
                eflImage.SaveAs(HttpContext.Current.Server.MapPath("~/admin/media/governingcouncil/" + tcode + ext));
                //rmg.GenerateThumbnails(0.5, flRearPlatePhoto.PostedFile.InputStream, HttpContext.Current.Server.MapPath("~/vehicleimages/" + tcode + ext), 800, 600);
                // sd.img1 = tcode + ext;
                ad.imagename = tcode + ext;
            }
            else
            {
                TrusteesData ada = new TrusteesData(int.Parse(lblId.Text));
                ad.imagename = ada.imagename;
            }
            ad.name = etxtHeading.Text;
            ad.twitter = etxtXLink.Text;
            ad.linkdin = etxtLinkedinLink.Text;
            string str = eCKEditor1.Text;
            string str1 = Server.HtmlDecode(str);
            ad.biodata = str1;
            ad.update(int.Parse(lblId.Text));
            Response.Redirect("our-trustees-admin.aspx");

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
                TrusteesData sd = new TrusteesData(ids);
                etxtHeading.Text = sd.name;
                etxtXLink.Text = sd.twitter;
                etxtLinkedinLink.Text = sd.linkdin;
                eCKEditor1.Text = sd.biodata;

                pnlAdd.Visible = false;
                pnlUpdate.Visible = true;
                pnlView.Visible = false;
            }
            else if (comm == "delete")
            {
                AdminLoginData ad = new AdminLoginData();
                DataSet ds = ad.getDetails("update trustees set status=0 where id=" + ids);
                Response.Redirect("our-trustees-admin.aspx");
            }
            else if (comm == "unblock")
            {
                AdminLoginData ad = new AdminLoginData();
                DataSet ds = ad.getDetails("update trustees set status=1 where id=" + ids);
                Response.Redirect("our-trustees-admin.aspx");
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