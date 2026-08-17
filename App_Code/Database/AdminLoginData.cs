using MySql.Data.MySqlClient;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for AdminLoginData
/// </summary>
public class AdminLoginData
{
    public AdminLoginData()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    public AdminLoginData(int ids)
    {
        Connection connect = new Connection();
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@id", ids));
        using (DataSet ds = connect.GetDataset("select * from user where id=@id", param))
        {
            if (ds.Tables[0].Rows.Count > 0)
            {
                HasValue = true;
                createdate = ds.Tables[0].Rows[0]["createdate"].ToString();
                name = ds.Tables[0].Rows[0]["name"].ToString();
                mobileno = ds.Tables[0].Rows[0]["mobileno"].ToString();
                email = ds.Tables[0].Rows[0]["email"].ToString();
                role = ds.Tables[0].Rows[0]["role"].ToString();
                username = ds.Tables[0].Rows[0]["username"].ToString();
                pass = ds.Tables[0].Rows[0]["pass"].ToString();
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
    public AdminLoginData(string username, string password)
    {
        Connection connect = new Connection();
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@username", username));
        param.Add(new MySqlParameter("@pass", password));
        using (DataSet ds = connect.GetDataset("select * from user where username=@username and pass=@pass", param))
        {
            if (ds.Tables[0].Rows.Count > 0)
            {
                HasValue = true;
                createdate = ds.Tables[0].Rows[0]["createdate"].ToString();
                name = ds.Tables[0].Rows[0]["name"].ToString();
                mobileno = ds.Tables[0].Rows[0]["mobileno"].ToString();
                email = ds.Tables[0].Rows[0]["email"].ToString();
                role = ds.Tables[0].Rows[0]["role"].ToString();
                username = ds.Tables[0].Rows[0]["username"].ToString();
                pass = ds.Tables[0].Rows[0]["pass"].ToString();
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
    public AdminLoginData(string usernames)
    {
        Connection connect = new Connection();
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@username", usernames));
        using (DataSet ds = connect.GetDataset("select * from user where username=@username", param))
        {
            if (ds.Tables[0].Rows.Count > 0)
            {
                HasValue = true;
                createdate = ds.Tables[0].Rows[0]["createdate"].ToString();
                name = ds.Tables[0].Rows[0]["name"].ToString();
                mobileno = ds.Tables[0].Rows[0]["mobileno"].ToString();
                email = ds.Tables[0].Rows[0]["email"].ToString();
                role = ds.Tables[0].Rows[0]["role"].ToString();
                username = ds.Tables[0].Rows[0]["username"].ToString();
                pass = ds.Tables[0].Rows[0]["pass"].ToString();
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
    public void updatePass(int ids)
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@pass", pass));

        Connection connect = new Connection();
        connect.ExecStatement("UPDATE user SET pass=@pass where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }
    public void updateRole(int ids)
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@role", role));

        Connection connect = new Connection();
        connect.ExecStatement("UPDATE user SET role=@role where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }
    public void update(int ids)
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@username", username));
        param.Add(new MySqlParameter("@pass", pass));
        param.Add(new MySqlParameter("@email", email));
        param.Add(new MySqlParameter("@role", role));
        param.Add(new MySqlParameter("@mobileno", mobileno));
        param.Add(new MySqlParameter("@name", name));
        Connection connect = new Connection();
        connect.ExecStatement("UPDATE user SET username=@username,pass=@pass,email=@email,role=@role,mobileno=@mobileno,name=@name where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }
    public void Save()
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@username", username));
        param.Add(new MySqlParameter("@pass", pass));
        param.Add(new MySqlParameter("@email", email));
        param.Add(new MySqlParameter("@role", role));
        param.Add(new MySqlParameter("@mobileno", mobileno));
        param.Add(new MySqlParameter("@name", name));
        param.Add(new MySqlParameter("@createdate", createdate));
        Connection connect = new Connection();
        connect.ExecStatement("INSERT INTO user(username,pass,email,role,mobileno,name,createdate) VALUES(@username,@pass,@email,@role,@mobileno,@name,@createdate)", param);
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
    public string createdate { get; set; }
    public string name { get; set; }
    public string mobileno { get; set; }
    public string email { get; set; }
    public string role { get; set; }
    public string pass { get; set; }
    public string username { get; set; }
    public bool HasValue { get; set; }
}