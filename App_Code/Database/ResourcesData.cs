using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using MySql.Data.MySqlClient;

/// <summary>
/// Summary description for ResourcesData
/// </summary>
public class ResourcesData
{
    public ResourcesData()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    public ResourcesData(int ids)
    {
        Connection connect = new Connection();
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@id", ids));
        using (DataSet ds = connect.GetDataset("select * from resources where id=@id", param))
        {
            if (ds.Tables[0].Rows.Count > 0)
            {
                HasValue = true;
                imagename = ds.Tables[0].Rows[0]["imagename"].ToString();
               // details = ds.Tables[0].Rows[0]["details"].ToString();
                title = ds.Tables[0].Rows[0]["title"].ToString();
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
        connect.ExecStatement("UPDATE resources SET status=@status where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }

    public void update(int ids)
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@imagename", imagename));
      //  param.Add(new MySqlParameter("@details", details));
        param.Add(new MySqlParameter("@title", title));
        param.Add(new MySqlParameter("@category", category));
        Connection connect = new Connection();
        connect.ExecStatement("UPDATE resources SET imagename=@imagename,title=@title,category=@category where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }
    public void Save()
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@imagename", imagename));
        //param.Add(new MySqlParameter("@details", details));
        param.Add(new MySqlParameter("@title", title));
        param.Add(new MySqlParameter("@category", category));
        Connection connect = new Connection();
        connect.ExecStatement("INSERT INTO resources(imagename,title,category) VALUES(@imagename,@title,@category)", param);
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
    //public string details { get; set; }
    public string title { get; set; }
    public string category { get; set; }
    public bool HasValue { get; set; }
}