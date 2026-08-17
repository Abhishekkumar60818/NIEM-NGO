using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using MySql.Data.MySqlClient;

/// <summary>
/// Summary description for MentorData
/// </summary>
public class MentorData
{
    public MentorData()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    public MentorData(int ids)
    {
        Connection connect = new Connection();
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@id", ids));
        using (DataSet ds = connect.GetDataset("select * from mentor where id=@id", param))
        {
            if (ds.Tables[0].Rows.Count > 0)
            {
                HasValue = true;
                dates = DateTime.Parse(ds.Tables[0].Rows[0]["dates"].ToString());
                name = ds.Tables[0].Rows[0]["name"].ToString();
                email = ds.Tables[0].Rows[0]["email"].ToString();
                mobile = ds.Tables[0].Rows[0]["mobile"].ToString();
                education = ds.Tables[0].Rows[0]["education"].ToString();
                pastexp = ds.Tables[0].Rows[0]["pastexp"].ToString();
                currentlocation = ds.Tables[0].Rows[0]["currentlocation"].ToString();
                areaexp = ds.Tables[0].Rows[0]["areaexp"].ToString();
                expwithstartup = ds.Tables[0].Rows[0]["expwithstartup"].ToString();
                whatsmoticate = ds.Tables[0].Rows[0]["whatsmoticate"].ToString();
                hourspermonth = ds.Tables[0].Rows[0]["hourspermonth"].ToString();

                id = int.Parse(ds.Tables[0].Rows[0]["id"].ToString());
                status = int.Parse(ds.Tables[0].Rows[0]["status"].ToString());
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
        connect.ExecStatement("UPDATE mentor SET status=@status where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }
    public void Save()
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@dates", dates));
        param.Add(new MySqlParameter("@name", name));
        param.Add(new MySqlParameter("@email", email));
        param.Add(new MySqlParameter("@mobile", mobile));
        param.Add(new MySqlParameter("@education", education));
        param.Add(new MySqlParameter("@pastexp", pastexp));
        param.Add(new MySqlParameter("@currentlocation", currentlocation));
        param.Add(new MySqlParameter("@areaexp", areaexp));
        param.Add(new MySqlParameter("@expwithstartup", expwithstartup));
        param.Add(new MySqlParameter("@whatsmoticate", whatsmoticate));
        param.Add(new MySqlParameter("@hourspermonth", hourspermonth));
        Connection connect = new Connection();
        connect.ExecStatement("INSERT INTO mentor(dates,name,email,mobile,education,pastexp,currentlocation,areaexp,expwithstartup,whatsmoticate,hourspermonth) VALUES(@dates,@name,@email,@mobile,@education,@pastexp,@currentlocation,@areaexp,@expwithstartup,@whatsmoticate,@hourspermonth)", param);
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
    public DateTime dates { get; set; }
    public string name { get; set; }
    public string email { get; set; }
    public string mobile { get; set; }
    public string education { get; set; }
    public string pastexp { get; set; }
    public string currentlocation { get; set; }
    public string areaexp { get; set; }
    public string expwithstartup { get; set; }
    public string whatsmoticate { get; set; }
    public string hourspermonth { get; set; }
    public bool HasValue { get; set; }
}