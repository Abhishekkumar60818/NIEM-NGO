using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class admin_testimonials : System.Web.UI.Page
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
                DataSet ds = ad.getDetails("SELECT * FROM testimonial");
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

            TestimonailData ad = new TestimonailData();
            var timeZoneInfo = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
            var now = TimeZoneInfo.ConvertTimeFromUtc(DateTime.UtcNow, timeZoneInfo);
            //DateTime dt = DateTime.ParseExact(now.ToString(), "dd/MM/yyyy", CultureInfo.InvariantCulture);
            //  string dddate = dt.ToString("yyyy-MM-dd");
            if (flImage.HasFile)
            {
                string tcode = "NIEM_testimonials_" + now.ToString("yyyy-MM-dd HH-mm-ss");
                tcode = tcode.Replace(':', '-');
                FileInfo photo = new FileInfo(flImage.FileName);
                string ext = photo.Extension;
                ImgReSize rmg = new ImgReSize();
                flImage.SaveAs(HttpContext.Current.Server.MapPath("~/admin/media/testimonials/" + tcode + ext));
                //rmg.GenerateThumbnails(0.5, flRearPlatePhoto.PostedFile.InputStream, HttpContext.Current.Server.MapPath("~/vehicleimages/" + tcode + ext), 800, 600);
                // sd.img1 = tcode + ext;
                ad.imagename = tcode + ext;
            }

            // ad.heading = txtHeading.Text;
            // ad.subheading = txtSubHeading.Text;
            ad.name = txtName.Text;
            ad.post = txtDesignation.Text;
            ad.review = txtReview.Text;
            ad.Save();
            Response.Redirect("testimonials.aspx");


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
            TestimonailData ad = new TestimonailData();
            if (eflImage.HasFile)
            {
                string tcode = "NIEM_testimonials_" + now.ToString("yyyy-MM-dd HH-mm-ss");
                tcode = tcode.Replace(':', '-');
                FileInfo photo = new FileInfo(eflImage.FileName);
                string ext = photo.Extension;
                ImgReSize rmg = new ImgReSize();
                eflImage.SaveAs(HttpContext.Current.Server.MapPath("~/admin/media/testimonials/" + tcode + ext));
                //rmg.GenerateThumbnails(0.5, flRearPlatePhoto.PostedFile.InputStream, HttpContext.Current.Server.MapPath("~/vehicleimages/" + tcode + ext), 800, 600);
                // sd.img1 = tcode + ext;
                ad.imagename = tcode + ext;
            }
            else
            {
                TestimonailData ada = new TestimonailData(int.Parse(lblId.Text));
                ad.imagename = ada.imagename;
            }
            ad.name = etxtName.Text;
            ad.post = etxtDesignation.Text;
            ad.review = etxtReview.Text;
            ad.update(int.Parse(lblId.Text));
            Response.Redirect("testimonials.aspx");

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
                TestimonailData sd = new TestimonailData(ids);
                etxtName.Text = sd.name;
                etxtDesignation.Text = sd.post;
                etxtReview.Text = sd.review;
                pnlAdd.Visible = false;
                pnlUpdate.Visible = true;
                pnlView.Visible = false;
            }
            else if (comm == "delete")
            {
                AdminLoginData ad = new AdminLoginData();
                DataSet ds = ad.getDetails("update testimonial set status=0 where id=" + ids);
                Response.Redirect("testimonials.aspx");
            }
            else if (comm == "unblock")
            {
                AdminLoginData ad = new AdminLoginData();
                DataSet ds = ad.getDetails("update testimonial set status=1 where id=" + ids);
                Response.Redirect("testimonials.aspx");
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