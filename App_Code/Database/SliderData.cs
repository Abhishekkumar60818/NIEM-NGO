using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using MySql.Data.MySqlClient;

/// <summary>
/// Summary description for SliderData
/// </summary>
public class SliderData
{
    public SliderData()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    public SliderData(int ids)
    {
        Connection connect = new Connection();
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@id", ids));
        using (DataSet ds = connect.GetDataset("select * from slider where id=@id", param))
        {
            if (ds.Tables[0].Rows.Count > 0)
            {
                HasValue = true;
                imagename = ds.Tables[0].Rows[0]["imagename"].ToString();
                heading = ds.Tables[0].Rows[0]["heading"].ToString();
                subheading = ds.Tables[0].Rows[0]["subheading"].ToString();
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
        connect.ExecStatement("UPDATE slider SET status=@status where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }

    public void update(int ids)
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@imagename", imagename));
        param.Add(new MySqlParameter("@heading", heading));
        param.Add(new MySqlParameter("@subheading", subheading));
        Connection connect = new Connection();
        connect.ExecStatement("UPDATE slider SET imagename=@imagename,heading=@heading,subheading=@subheading where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }
    public void Save()
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@imagename", imagename));
        param.Add(new MySqlParameter("@heading", heading));
        param.Add(new MySqlParameter("@subheading", subheading));
        Connection connect = new Connection();
        connect.ExecStatement("INSERT INTO slider(imagename,heading,subheading) VALUES(@imagename,@heading,@subheading)", param);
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
    public string imagename { get; set; }
    public string heading { get; set; }
    public string subheading { get; set; }
    public bool HasValue { get; set; }
}