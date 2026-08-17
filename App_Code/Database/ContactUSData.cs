using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using DocumentFormat.OpenXml.Spreadsheet;
using MySql.Data.MySqlClient;

/// <summary>
/// Summary description for ContactUSData
/// </summary>
public class ContactUSData
{
    public ContactUSData()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    public ContactUSData(int ids)
    {
        Connection connect = new Connection();
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@id", ids));
        using (DataSet ds = connect.GetDataset("select * from contactus where id=@id", param))
        {
            if (ds.Tables[0].Rows.Count > 0)
            {
                HasValue = true;
                dates = ds.Tables[0].Rows[0]["dates"].ToString();
                name = ds.Tables[0].Rows[0]["name"].ToString();
                email = ds.Tables[0].Rows[0]["email"].ToString();
                mobile = ds.Tables[0].Rows[0]["mobile"].ToString();
                subject = ds.Tables[0].Rows[0]["subject"].ToString();
                msg = ds.Tables[0].Rows[0]["msg"].ToString();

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
        connect.ExecStatement("UPDATE contactus SET status=@status where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }

    public void update(int ids)
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@dates", dates));
        param.Add(new MySqlParameter("@name", name));
        param.Add(new MySqlParameter("@email", email));
        param.Add(new MySqlParameter("@mobile", mobile));
        param.Add(new MySqlParameter("@subject", subject));
        param.Add(new MySqlParameter("@msg", msg));
        Connection connect = new Connection();
        connect.ExecStatement("UPDATE contactus SET dates=@dates,name=@name,email=@email,mobile=@mobile,subject=@subject,msg=@msg where id=" + ids, param);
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
        param.Add(new MySqlParameter("@subject", subject));
        param.Add(new MySqlParameter("@msg", msg));
        Connection connect = new Connection();
        connect.ExecStatement("INSERT INTO contactus(dates,name,email,mobile,subject,msg) VALUES(@dates,@name,@email,@mobile,@subject,@msg)", param);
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
    public string dates { get; set; }
    public string name { get; set; }
    public string email { get; set; }
    public string mobile { get; set; }
    public string subject { get; set; }
    public string msg { get; set; }
    public bool HasValue { get; set; }
}