using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class contact : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            if (!string.IsNullOrEmpty((txtName.Text)))
            {
                if (!string.IsNullOrEmpty(txtEmail.Text))
                {
                    if (!string.IsNullOrEmpty(txtMobile.Text))
                    {
                        if (!string.IsNullOrEmpty(txtSubject.Text))
                        {
                            if (!string.IsNullOrEmpty(txtMsg.Text))
                            {
                                
                                    var timeZoneInfo = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
                                    var now = TimeZoneInfo.ConvertTimeFromUtc(DateTime.UtcNow, timeZoneInfo);
                                    ContactUSData cd = new ContactUSData();
                                    cd.name = txtName.Text;
                                    cd.email = txtEmail.Text;
                                    cd.mobile = txtMobile.Text;
                                    cd.subject = txtSubject.Text;
                                    cd.msg = txtMsg.Text;
                                    cd.dates = now.ToString("yyyy-MM-dd HH:mm:ss");
                                    cd.Save();
                                    ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Thank you, We will contact you soon');", true);
                                    // Response.Redirect("contact.aspx");
                                    txtName.Text = "";
                                    txtEmail.Text = "";
                                    txtMobile.Text = "";
                                    txtSubject.Text = "";
                                    txtMsg.Text = "";
                               
                            }
                            else
                            {
                                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Enter Message');", true);
                                txtMsg.Focus();
                            }
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Enter Subject');", true);
                            txtSubject.Focus();
                        }
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Enter Mobile No.');", true);
                        txtMobile.Focus();
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Enter Email');", true);
                    txtEmail.Focus();
                }
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Enter Your Name');", true);
                txtName.Focus();
            }
        }
        catch { }
    }
}