using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using MySql.Data.MySqlClient;

/// <summary>
/// Summary description for AboutUsData
/// </summary>
public class AboutUsData
{
    public AboutUsData()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    public AboutUsData(int ids)
    {
        Connection connect = new Connection();
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@id", ids));
        using (DataSet ds = connect.GetDataset("select * from about where id=@id", param))
        {
            if (ds.Tables[0].Rows.Count > 0)
            {
                HasValue = true;
                imageabout = ds.Tables[0].Rows[0]["imageabout"].ToString();
                tagline = ds.Tables[0].Rows[0]["tagline"].ToString();
                description = ds.Tables[0].Rows[0]["description"].ToString();
                shortdescription = ds.Tables[0].Rows[0]["shortdescription"].ToString();
                mission = ds.Tables[0].Rows[0]["mission"].ToString();
                shortmission = ds.Tables[0].Rows[0]["shortmission"].ToString();
                missionimage = ds.Tables[0].Rows[0]["missionimage"].ToString();
                vission = ds.Tables[0].Rows[0]["vission"].ToString();
                shortvission = ds.Tables[0].Rows[0]["shortvission"].ToString();
                vissionimage = ds.Tables[0].Rows[0]["vissionimage"].ToString();
                id = int.Parse(ds.Tables[0].Rows[0]["id"].ToString());
                status = int.Parse(ds.Tables[0].Rows[0]["status"].ToString());
                expyear = int.Parse(ds.Tables[0].Rows[0]["expyear"].ToString());
            }
            else
            {
                HasValue = false;
            }
        }
        connect.Dispose();
        connect = null;
    }
    public void updateStatus(int ids)
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@status", status));

        Connection connect = new Connection();
        connect.ExecStatement("UPDATE about SET status=@status where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }

    public void update(int ids)
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@imageabout", imageabout));
        param.Add(new MySqlParameter("@tagline", tagline));
        param.Add(new MySqlParameter("@description", description));
        param.Add(new MySqlParameter("@shortdescription", shortdescription));
        param.Add(new MySqlParameter("@mission", mission));
        param.Add(new MySqlParameter("@expyear", expyear));
        param.Add(new MySqlParameter("@shortmission", shortmission));
        param.Add(new MySqlParameter("@missionimage", missionimage));
        param.Add(new MySqlParameter("@vission", vission));
        param.Add(new MySqlParameter("@shortvission", shortvission));
        param.Add(new MySqlParameter("@vissionimage", vissionimage));
        Connection connect = new Connection();
        connect.ExecStatement("UPDATE about SET vissionimage=@vissionimage,shortvission=@shortvission,vission=@vission,missionimage=@missionimage,shortmission=@shortmission,expyear=@expyear,imageabout=@imageabout,tagline=@tagline,description=@description,shortdescription=@shortdescription,mission=@mission where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }
    public void Save()
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@imageabout", imageabout));
        param.Add(new MySqlParameter("@tagline", tagline));
        param.Add(new MySqlParameter("@description", description));
        param.Add(new MySqlParameter("@shortdescription", shortdescription));
        param.Add(new MySqlParameter("@mission", mission));
        param.Add(new MySqlParameter("@expyear", expyear));
        param.Add(new MySqlParameter("@shortmission", shortmission));
        param.Add(new MySqlParameter("@missionimage", missionimage));
        param.Add(new MySqlParameter("@vission", vission));
        param.Add(new MySqlParameter("@shortvission", shortvission));
        param.Add(new MySqlParameter("@vissionimage", vissionimage));
        Connection connect = new Connection();
        connect.ExecStatement("INSERT INTO about(imageabout,tagline,description,shortdescription,mission,expyear,shortmission,missionimage,vission,shortvission,vissionimage) VALUES(@imageabout,@tagline,@description,@shortdescription,@mission,@expyear,@shortmission,@missionimage,@vission,@shortvission,@vissionimage)", param);
        connect.Dispose();
        connect = null;
    }
    public DataSet getDetails(String query)
    {
        Connection connect = new Connection();
        List<MySqlParameter> param = new List<MySqlParameter>();

        DataSet ds = connect.GetDataset(query);
        return ds;
    }
    public int id { get; set; }
    public int status { get; set; }
    public int expyear { get; set; }
    public string imageabout { get; set; }
    public string tagline { get; set; }
    public string description { get; set; }
    public string shortdescription { get; set; }
    public string mission { get; set; }
    public string shortmission { get; set; }
    public string missionimage { get; set; }
    public string vission { get; set; }
    public string shortvission { get; set; }
    public string vissionimage { get; set; }
    public bool HasValue { get; set; }
}