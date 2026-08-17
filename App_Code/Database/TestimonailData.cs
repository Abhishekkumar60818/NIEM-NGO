using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services.Description;
using MySql.Data.MySqlClient;

/// <summary>
/// Summary description for TestimonailData
/// </summary>
public class TestimonailData
{
    public TestimonailData()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    public TestimonailData(int ids)
    {
        Connection connect = new Connection();
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@id", ids));
        using (DataSet ds = connect.GetDataset("select * from testimonial where id=@id", param))
        {
            if (ds.Tables[0].Rows.Count > 0)
            {
                HasValue = true;
                imagename = ds.Tables[0].Rows[0]["imagename"].ToString();
                name = ds.Tables[0].Rows[0]["name"].ToString();
                post = ds.Tables[0].Rows[0]["post"].ToString();
                review = ds.Tables[0].Rows[0]["review"].ToString();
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
        connect.ExecStatement("UPDATE testimonial SET status=@status where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }

    public void update(int ids)
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@imagename", imagename));
        param.Add(new MySqlParameter("@name", name));
        param.Add(new MySqlParameter("@post", post));
        param.Add(new MySqlParameter("@review", review));
        Connection connect = new Connection();
        connect.ExecStatement("UPDATE testimonial SET imagename=@imagename,name=@name,post=@post,review=@review where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }
    public void Save()
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@imagename", imagename));
        param.Add(new MySqlParameter("@name", name));
        param.Add(new MySqlParameter("@post", post));
        param.Add(new MySqlParameter("@review", review));
        Connection connect = new Connection();
        connect.ExecStatement("INSERT INTO testimonial(imagename,name,post,review) VALUES(@imagename,@name,@post,@review)", param);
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
    public string name { get; set; }
    public string post { get; set; }
    public string review { get; set; }
    public bool HasValue { get; set; }
}