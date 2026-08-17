using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        AdminLoginData ad = new AdminLoginData();
        DataSet ds = ad.getDetails("SELECT * FROM slider where status=1 order by id ");
        rptrSlider.DataSource = ds;
        rptrSlider.DataBind();
        rptrSliderBottom.DataSource = ds;
        rptrSliderBottom.DataBind();


        DataSet dsPartners = ad.getDetails("SELECT * FROM partner where status=1 order by id ");
        rptrPartners.DataSource = dsPartners;
        rptrPartners.DataBind();
        if (dsPartners.Tables[0].Rows.Count < 1)
        {
            divPartner.Visible = false;
        }
        else
        {
            divPartner.Visible = true;
        }

        DataSet dsFaq = ad.getDetails("SELECT * FROM faq where status=1 order by id ");
        rptrFaq.DataSource = dsFaq;
        rptrFaq.DataBind();

        DataSet dsTestimonial = ad.getDetails("SELECT * FROM testimonial where status=1 order by id ");
        rptrTestimonial.DataSource = dsTestimonial;
        rptrTestimonial.DataBind();

        DataSet dsCertification = ad.getDetails("SELECT * FROM certifications where status=1 order by id ");
        rptrCertification.DataSource = dsCertification;
        rptrCertification.DataBind();

        OurConceptData oc = new OurConceptData(1);
        lblDescription.Text = oc.shortdescription;

        DataSet dsStories = ad.getDetails("SELECT * FROM stories where status=1 order by id ");
        rptrStories.DataSource = dsStories;
        rptrStories.DataBind();

        DataSet dsgover = ad.getDetails("SELECT * FROM governing_council where status=1 order by id limit 6");
        rptrGover.DataSource = dsgover;
        rptrGover.DataBind();


        DataSet dsTurstee = ad.getDetails("SELECT * FROM trustees where status=1 order by id");
        rptrTurtee.DataSource = dsTurstee;
        rptrTurtee.DataBind();

        DataSet dsAbout = ad.getDetails("SELECT * FROM about where status=1 order by id ");
        rptrAbout.DataSource = dsAbout;
        rptrAbout.DataBind();

        DataSet dsBlog = ad.getDetails("SELECT * FROM blog  order by id desc limit 3");
        rptrSuccess.DataSource = dsBlog;
        rptrSuccess.DataBind();
    }
    [WebMethod]
    public static List<TestimonailData> GetReview(string searchs)
    {

        List<TestimonailData> tmp = new List<TestimonailData>();
        AdminLoginData ad = new AdminLoginData();

        DataSet dss = ad.getDetails("SELECT * FROM testimonial where status=1 and id='" + searchs + "'");
        for (int i = 0; i < dss.Tables[0].Rows.Count; i++)
        {
            TestimonailData rd = new TestimonailData();
            rd.name = dss.Tables[0].Rows[i]["name"].ToString();
            rd.post = dss.Tables[0].Rows[i]["post"].ToString();
            rd.imagename = dss.Tables[0].Rows[i]["imagename"].ToString();
            rd.review = dss.Tables[0].Rows[i]["review"].ToString();
            tmp.Add(rd);

        }

        return tmp;

    }
}