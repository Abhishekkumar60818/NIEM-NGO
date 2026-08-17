using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class admin_about_admin : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            if (!IsPostBack)
            {


                AboutUsData ad = new AboutUsData(1);
                txtShortAboutUs.Text = ad.shortdescription;
                CKEditor1.Text = ad.description;
                txtTagLine.Text = ad.tagline;
                txtExpYear.Text=ad.expyear.ToString();
                txtShortMission.Text = ad.shortmission;
                txtMission.Text = ad.mission;
                txtShortVision.Text = ad.shortvission;
                txtVision.Text=ad.vission;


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

            AboutUsData ad = new AboutUsData();
            // ad.shortdescription = txtQuestion.Text;
            AboutUsData adO = new AboutUsData(1);
            var timeZoneInfo = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
            var now = TimeZoneInfo.ConvertTimeFromUtc(DateTime.UtcNow, timeZoneInfo);

            ad.shortdescription= txtShortAboutUs.Text;
            
            ad.tagline= txtTagLine.Text;
            ad.expyear=int.Parse(txtExpYear.Text);
            ad.shortmission= txtShortMission.Text;
            ad.shortvission= txtShortVision.Text;
            string str = CKEditor1.Text;
            string str1 = Server.HtmlDecode(str);
            ad.description = str1;

            string strM = txtMission.Text;
            string str1M = Server.HtmlDecode(strM);
            ad.mission = str1M;
            string strV = txtVision.Text;
            string str1V = Server.HtmlDecode(strV);
            ad.vission = str1V;
            //txtVision.Text = ad.vission;
            if (flAboutImage.HasFile)
            {
                string tcode = "NIEM_aboutus_Banner" + now.ToString("yyyy-MM-dd HH-mm-ss");
                tcode = tcode.Replace(':', '-');
                FileInfo photo = new FileInfo(flAboutImage.FileName);
                string ext = photo.Extension;
                ImgReSize rmg = new ImgReSize();
                flAboutImage.SaveAs(HttpContext.Current.Server.MapPath("~/admin/media/aboutus/" + tcode + ext));
                //rmg.GenerateThumbnails(0.5, flRearPlatePhoto.PostedFile.InputStream, HttpContext.Current.Server.MapPath("~/vehicleimages/" + tcode + ext), 800, 600);
                // sd.img1 = tcode + ext;
                ad.imageabout = tcode + ext;
            }
            else
            {
                ad.imageabout = adO.imageabout;
            }
            if (flMissionImage.HasFile)
            {
                string tcode = "NIEM_Mission_Banner" + now.ToString("yyyy-MM-dd HH-mm-ss");
                tcode = tcode.Replace(':', '-');
                FileInfo photo = new FileInfo(flMissionImage.FileName);
                string ext = photo.Extension;
                ImgReSize rmg = new ImgReSize();
                flMissionImage.SaveAs(HttpContext.Current.Server.MapPath("~/admin/media/aboutus/" + tcode + ext));
                //rmg.GenerateThumbnails(0.5, flRearPlatePhoto.PostedFile.InputStream, HttpContext.Current.Server.MapPath("~/vehicleimages/" + tcode + ext), 800, 600);
                // sd.img1 = tcode + ext;
                ad.missionimage = tcode + ext;
            }
            else
            {
                ad.missionimage = adO.missionimage;
            }
            if (flVisionImage.HasFile)
            {
                string tcode = "NIEM_vissionimage_Banner" + now.ToString("yyyy-MM-dd HH-mm-ss");
                tcode = tcode.Replace(':', '-');
                FileInfo photo = new FileInfo(flVisionImage.FileName);
                string ext = photo.Extension;
                ImgReSize rmg = new ImgReSize();
                flVisionImage.SaveAs(HttpContext.Current.Server.MapPath("~/admin/media/aboutus/" + tcode + ext));
                //rmg.GenerateThumbnails(0.5, flRearPlatePhoto.PostedFile.InputStream, HttpContext.Current.Server.MapPath("~/vehicleimages/" + tcode + ext), 800, 600);
                // sd.img1 = tcode + ext;
                ad.vissionimage = tcode + ext;
            }
            else
            {
                ad.vissionimage = adO.vissionimage;
            }

            ad.update(1);
            Response.Redirect("about-admin.aspx");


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