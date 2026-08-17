using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Mail;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AjaxControlToolkit.HTMLEditor.ToolbarButton;

public partial class mentor : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            if (!string.IsNullOrEmpty(txtName.Text) && !string.IsNullOrEmpty(txtMobileNumber.Text) && !string.IsNullOrEmpty(txtEmail.Text) && !string.IsNullOrEmpty(txtEducation.Text) && !string.IsNullOrEmpty(txtPastExp.Text) && !string.IsNullOrEmpty(txtCurrentLocation.Text) && !string.IsNullOrEmpty(txtExpWithStartup.Text) && !string.IsNullOrEmpty(txtMotivate.Text) && !string.IsNullOrEmpty(txthours.Text))

            {
                var timeZoneInfo = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
                var now = TimeZoneInfo.ConvertTimeFromUtc(DateTime.UtcNow, timeZoneInfo);
                string fruit = Request.Form["expertise"];
                string oth = Request.Form["otherexpertise"];
                string areaofint = "";
                if (!string.IsNullOrEmpty(oth))
                {
                    areaofint = fruit + "," + oth;
                }
                else
                {
                    areaofint = fruit;
                }
                //string color = ddlColors.Value;
                MentorData md = new MentorData();
                md.dates = now;
                md.name = txtName.Text;
                md.mobile = txtMobileNumber.Text;
                md.email = txtEmail.Text;
                md.education = txtEducation.Text;
                md.pastexp = txtPastExp.Text;
                md.currentlocation = txtCurrentLocation.Text;
                md.areaexp = areaofint;
                md.expwithstartup = txtExpWithStartup.Text;
                md.whatsmoticate = txtMotivate.Text;
                md.hourspermonth = txthours.Text;
                md.Save();

                //string username = "dharampal@par-ken.com";
                //string mailTo = "dhrmpl43@gmail.com";

                //MailMessage message = new MailMessage();
                //SmtpClient client = new SmtpClient();
                //message.From = new MailAddress(username);
                //message.Subject = "New Mentor";
                //message.Body = "Name :- " + txtName.Text + "</br>Mobile No : " + txtMobileNumber.Text + "</br> Email : " + txtEmail.Text + "</br> Educational Qualifications :- " + txtEducation.Text + "</br>Past Entrepreneurial Experience :- "+ txtPastExp.Text + "</br>Current location :- "+ txtCurrentLocation.Text + "</br>Area of Expertise (please share in detail) :- "+ areaofint + "</br>Experience with Startups :- "+ txtExpWithStartup.Text + "</br>What motivates you to become a mentor? :- "+ txtMotivate.Text + "</br>How many hours can you dedicate to mentorship per month? :- "+ txthours.Text ;
                //message.To.Add(mailTo);
                //client.EnableSsl = false;
                //client.UseDefaultCredentials = false;
                //client.Port = 25;
                //client.Host = "relay-hosting.secureserver.net";
                //client.Send(message);



                //string to = "dhrmpl43@gmail.com"; //To address    
                //string from = "dharampal@par-ken.com"; //From address    
                //MailMessage message = new MailMessage(from, to);

                //string mailbody = "Name :- " + txtName.Text + "</br>Mobile No : " + txtMobileNumber.Text + "</br> Email : " + txtEmail.Text + "</br> Educational Qualifications :- " + txtEducation.Text + "</br>Past Entrepreneurial Experience :- " + txtPastExp.Text + "</br>Current location :- " + txtCurrentLocation.Text + "</br>Area of Expertise (please share in detail) :- " + areaofint + "</br>Experience with Startups :- " + txtExpWithStartup.Text + "</br>What motivates you to become a mentor? :- " + txtMotivate.Text + "</br>How many hours can you dedicate to mentorship per month? :- " + txthours.Text;
                //message.Subject = "New Mentor";
                //message.Body = mailbody;
                //message.BodyEncoding = Encoding.UTF8;
                //message.IsBodyHtml = true;
                //SmtpClient client = new SmtpClient("smtp.gmail.com", 587); //Gmail smtp    
                //System.Net.NetworkCredential basicCredential1 = new
                //System.Net.NetworkCredential("dharampal@par-ken.com", "Dharam@0609");
                //client.EnableSsl = false;
                //client.UseDefaultCredentials = false;
                //client.Credentials = basicCredential1;
                //try
                //{
                //    client.Send(message);
                //}

                //catch (Exception ex)
                //{
                //    throw ex;
                //}



                MailMessage mail = new MailMessage();
                mail.From = new MailAddress("parken.dharam@gmail.com");
                mail.To.Add("nathmaljeedemo@gmail.com");
                mail.Subject = "New Mentor";
                mail.IsBodyHtml = true;
                //mail.Body += "<html>";
                //mail.Body += "<body>";
                mail.Body += "<table>";

                mail.Body += "<tr><td>Name : </td><td> " + txtName.Text + "</td></tr>";
                mail.Body += "<tr><td>Mobile No. : </td><td> " + txtMobileNumber.Text + "</td></tr>";
                mail.Body += "<tr><td>Email : </td><td> " + txtEmail.Text + "</td></tr>";
                mail.Body += "<tr><td>Educational Qualifications : </td><td> " + txtEducation.Text + "</td></tr>";
                mail.Body += "<tr><td>Past Entrepreneurial Experience : </td><td> " + txtPastExp.Text + "</td></tr>";
                mail.Body += "<tr><td>Current location : </td><td> " + txtCurrentLocation.Text + "</td></tr>";
                mail.Body += "<tr><td>Area of Expertise (please share in detail) : </td><td> " + areaofint + "</td></tr>";
                mail.Body += "<tr><td>Experience with Startups : </td><td> " + txtExpWithStartup.Text + "</td></tr>";
                mail.Body += "<tr><td>What motivates you to become a mentor? : </td><td> " + txtMotivate.Text + "</td></tr>";
                mail.Body += "<tr><td>How many hours can you dedicate to mentorship per month? : </td><td> " + txthours.Text + "</td></tr>";


                mail.Body += "</table>";
                //mail.Body += "</body>";
                //mail.Body += "</html>";
              //  IsBodyHtml = true
                SmtpClient smtpServer = new SmtpClient("smtp.gmail.com");
                smtpServer.Port = 587;
                smtpServer.Credentials = new NetworkCredential("parken.dharam@gmail.com", "nght qnvy fjaj lryq");
                smtpServer.EnableSsl = true;
               
                smtpServer.Send(mail);
                txtName.Text = "";
                txtMobileNumber.Text = "";
                txtEmail.Text = "";
                txtEducation.Text = "";
                txtPastExp.Text = "";
                txtCurrentLocation.Text = "";
                txtExpWithStartup.Text = "";
                txtMotivate.Text = "";
                txthours.Text = "";

                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Thank you, We will contact you soon');window.location='mentor.aspx';", true);
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Please enter all values');", true);
            }
        }
        catch
        {

        }
    }
}