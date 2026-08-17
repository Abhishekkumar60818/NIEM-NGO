using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using MySql.Data.MySqlClient;

/// <summary>
/// Summary description for RealStoriesData
/// </summary>
public class RealStoriesData
{
    public RealStoriesData()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    public RealStoriesData(int ids)
    {
        Connection connect = new Connection();
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@id", ids));
        using (DataSet ds = connect.GetDataset("select * from stories where id=@id", param))
        {
            if (ds.Tables[0].Rows.Count > 0)
            {
                HasValue = true;
                urls = ds.Tables[0].Rows[0]["urls"].ToString();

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
        connect.ExecStatement("UPDATE stories SET status=@status where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }

    public void update(int ids)
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@urls", urls));
        Connection connect = new Connection();
        connect.ExecStatement("UPDATE stories SET urls=@urls where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }
    public void Save()
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@urls", urls));
        Connection connect = new Connection();
        connect.ExecStatement("INSERT INTO stories(urls) VALUES(@urls)", param);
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
    public string urls { get; set; }
    public bool HasValue { get; set; }
}