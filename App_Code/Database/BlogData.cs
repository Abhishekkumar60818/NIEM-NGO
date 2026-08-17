using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using MySql.Data.MySqlClient;

/// <summary>
/// Summary description for BlogData
/// </summary>
public class BlogData
{
    public BlogData()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    public BlogData(int ids)
    {
        Connection connect = new Connection();
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@id", ids));
        using (DataSet ds = connect.GetDataset("select * from blog where id=@id", param))
        {
            if (ds.Tables[0].Rows.Count > 0)
            {
                HasValue = true;
                imagename = ds.Tables[0].Rows[0]["imagename"].ToString();
                details = ds.Tables[0].Rows[0]["details"].ToString();
                title = ds.Tables[0].Rows[0]["title"].ToString();
                dates = ds.Tables[0].Rows[0]["dates"].ToString();
                category = ds.Tables[0].Rows[0]["category"].ToString();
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
        connect.ExecStatement("UPDATE blog SET status=@status where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }

    public void update(int ids)
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@imagename", imagename));
        param.Add(new MySqlParameter("@details", details));
        param.Add(new MySqlParameter("@title", title));
        param.Add(new MySqlParameter("@category", category));
        Connection connect = new Connection();
        connect.ExecStatement("UPDATE blog SET imagename=@imagename,details=@details,title=@title,category=@category where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }
    public void Save()
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@imagename", imagename));
        param.Add(new MySqlParameter("@details", details));
        param.Add(new MySqlParameter("@title", title));
        param.Add(new MySqlParameter("@dates", dates));
        param.Add(new MySqlParameter("@category", category));
        Connection connect = new Connection();
        connect.ExecStatement("INSERT INTO blog(imagename,details,title,dates,category) VALUES(@imagename,@details,@title,@dates,@category)", param);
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
    public string details { get; set; }
    public string title { get; set; }
    public string dates { get; set; }
    public string category { get; set; }
    public bool HasValue { get; set; }
}