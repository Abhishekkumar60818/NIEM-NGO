using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Net.Mail;
using System.Net;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class mentee : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            pnlStep1.Visible = true;
            pnlStep2.Visible = false;
            pnlStep3.Visible = false;

        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            string fruit = Request.Form["challenges"];
            string oth = Request.Form["othertextbox"];
            string areaofint = "";
            if (!string.IsNullOrEmpty(oth))
            {
                areaofint = fruit + "," + oth;
            }
            else
            {
                areaofint = fruit;
            }
            if (!string.IsNullOrEmpty(areaofint) && !string.IsNullOrEmpty(txtexpectationsfromniem.Text) && !string.IsNullOrEmpty(txtwhydoyouthinkyouneedmentorship.Text) && !string.IsNullOrEmpty(txtwhatinspiredyoutostartabusiness.Text) && !string.IsNullOrEmpty(txtwhatisyourtargetmarket.Text) && !string.IsNullOrEmpty(txthowdoyoucreatevalueforyourcustomers.Text) && !string.IsNullOrEmpty(txtsalesprojection.Text))
            {
                var timeZoneInfo = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
                var now = TimeZoneInfo.ConvertTimeFromUtc(DateTime.UtcNow, timeZoneInfo);
                MenteeData md = new MenteeData();

                md.whatinspiredyoutostartabusiness = txtwhatinspiredyoutostartabusiness.Text;
                md.whatisyourtargetmarket = txtwhatisyourtargetmarket.Text;
                md.howdoyoucreatevalueforyourcustomers = txthowdoyoucreatevalueforyourcustomers.Text;
                md.salesprojection = txtsalesprojection.Text;
                md.whydoyouthinkyouneedmentorship = txtwhydoyouthinkyouneedmentorship.Text;
                md.expectationsfromniem = txtexpectationsfromniem.Text;
                md.currentchallenges = areaofint;
                md.SaveStep3(int.Parse(lblids.Text));
                



                MailMessage mail = new MailMessage();
                mail.From = new MailAddress("parken.dharam@gmail.com");
                mail.To.Add("nathmaljeedemo@gmail.com");
                mail.Subject = "New Mentor";
                mail.IsBodyHtml = true;
                //mail.Body += "<html>";
                //mail.Body += "<body>";
                mail.Body += "<table>";

                mail.Body += "<tr><td>Founder's Name : </td><td> " + txtName.Text + "</td></tr>";
                mail.Body += "<tr><td>Email Address : </td><td> " + txtEmail.Text + "</td></tr>";
                mail.Body += "<tr><td>Mobile Number : </td><td> " + txtMobile.Text + "</td></tr>";
                mail.Body += "<tr><td>Startup Name : </td><td> " + txtstartupname.Text + "</td></tr>";
                mail.Body += "<tr><td>Legal Entity Name : </td><td> " + txtlegalentityname.Text + "</td></tr>";
                mail.Body += "<tr><td>Residential Address : </td><td> " + txtresidentialaddress.Text + "</td></tr>";
                mail.Body += "<tr><td>Website : </td><td> " + txtwebsite.Text + "</td></tr>";
                mail.Body += "<tr><td>Total Number of Employees : </td><td> " + txttotalnumberofemployees.Text + "</td></tr>";
                mail.Body += "<tr><td>Revenue (in Lakhs) : </td><td> " + txtrevenue.Text + "</td></tr>";
                mail.Body += "<tr><td>What inspired you to start a business? : </td><td> " + txtwhatinspiredyoutostartabusiness.Text + "</td></tr>";
                mail.Body += "<tr><td>What is your target market? : </td><td> " + txtwhatisyourtargetmarket.Text + "</td></tr>";
                mail.Body += "<tr><td>How do you create value for your customers? : </td><td> " + txthowdoyoucreatevalueforyourcustomers.Text + "</td></tr>";
                mail.Body += "<tr><td>What is your sales projection three years from now? Briefly describe your plan to achieve it. : </td><td> " + txtsalesprojection.Text + "</td></tr>";
                mail.Body += "<tr><td>Why do you think you need mentorship? : </td><td> " + txtwhydoyouthinkyouneedmentorship.Text + "</td></tr>";
                mail.Body += "<tr><td>What are your expectations from NIEM’s mentors? : </td><td> " + txtexpectationsfromniem.Text + "</td></tr>";
                mail.Body += "<tr><td>Top 3 Current Challenges (select any 3) : </td><td> " + areaofint + "</td></tr>";
                


                mail.Body += "</table>";
                //mail.Body += "</body>";
                //mail.Body += "</html>";
                //  IsBodyHtml = true
                SmtpClient smtpServer = new SmtpClient("smtp.gmail.com");
                smtpServer.Port = 587;
                smtpServer.Credentials = new NetworkCredential("parken.dharam@gmail.com", "nght qnvy fjaj lryq");
                smtpServer.EnableSsl = true;

                smtpServer.Send(mail);


                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Thank you, We will contact you soon');window.location='mentee.aspx';", true);
                txtName.Text = "";
                txtEmail.Text = "";
                txtMobile.Text = "";
                txtstartupname.Text = "";
                txtlegalentityname.Text = "";
                txtresidentialaddress.Text = "";
                txtwebsite.Text = "";
                txttotalnumberofemployees.Text = "";
                txtrevenue.Text = "";
                txtwhatinspiredyoutostartabusiness.Text = "";
                txtwhatisyourtargetmarket.Text = "";
                txthowdoyoucreatevalueforyourcustomers.Text = "";
                txtsalesprojection.Text = "";
                txtwhydoyouthinkyouneedmentorship.Text = "";
                txtexpectationsfromniem.Text = "";
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Please fill all details');", true);
            }
        }
        catch { }
    }

    protected void lnkbtnNext1_Click(object sender, EventArgs e)
    {
        try
        {
            if (!string.IsNullOrEmpty(txtName.Text) && !string.IsNullOrEmpty(txtEmail.Text) && !string.IsNullOrEmpty(txtMobile.Text) && !string.IsNullOrEmpty(txtstartupname.Text))
            {
                pnlStep1.Visible = false;
                pnlStep2.Visible = true;
                pnlStep3.Visible = false;
                var timeZoneInfo = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
                var now = TimeZoneInfo.ConvertTimeFromUtc(DateTime.UtcNow, timeZoneInfo);
                MenteeData md = new MenteeData();
                md.name = txtName.Text;
                md.email = txtEmail.Text;
                md.mobile = txtMobile.Text;
                md.startupname = txtstartupname.Text;
                md.dates = now;
                md.SaveStep1();
                MenteeData md1 = new MenteeData(txtMobile.Text, txtEmail.Text);
                lblids.Text = md1.id.ToString();
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Please fill all details');", true);
            }

        }
        catch { }
    }

    protected void lnkbtnNext2_Click(object sender, EventArgs e)
    {
        try
        {
            if (!string.IsNullOrEmpty(txtlegalentityname.Text) && !string.IsNullOrEmpty(txtresidentialaddress.Text) && !string.IsNullOrEmpty(txtwebsite.Text) && !string.IsNullOrEmpty(txttotalnumberofemployees.Text) && !string.IsNullOrEmpty(txtrevenue.Text) && fluploadpitchdeck.HasFile)
            {
                pnlStep1.Visible = false;
                pnlStep2.Visible = false;
                pnlStep3.Visible = true;
                var timeZoneInfo = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
                var now = TimeZoneInfo.ConvertTimeFromUtc(DateTime.UtcNow, timeZoneInfo);
                MenteeData md = new MenteeData();
                md.legalentityname = txtlegalentityname.Text;
                md.residentialaddress = txtresidentialaddress.Text;
                md.website = txtwebsite.Text;
                md.totalnumberofemployees = (txttotalnumberofemployees.Text);
                md.revenue = txtrevenue.Text;
                if (fluploadpitchdeck.HasFile)
                {
                    string tcode = "NIEM_extimg_Banner" + now.ToString("yyyy-MM-dd HH-mm-ss");
                    tcode = tcode.Replace(':', '-');
                    FileInfo photo = new FileInfo(fluploadpitchdeck.FileName);
                    string ext = photo.Extension;
                    ImgReSize rmg = new ImgReSize();
                    fluploadpitchdeck.SaveAs(HttpContext.Current.Server.MapPath("~/admin/media/extimg/" + tcode + ext));
                    //rmg.GenerateThumbnails(0.5, flRearPlatePhoto.PostedFile.InputStream, HttpContext.Current.Server.MapPath("~/vehicleimages/" + tcode + ext), 800, 600);
                    // sd.img1 = tcode + ext;
                    md.uploadpitchdeck = tcode + ext;
                }
                md.SaveStep2(int.Parse(lblids.Text));
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Please fill all details');", true);
            }
        }
        catch { }
    }
}