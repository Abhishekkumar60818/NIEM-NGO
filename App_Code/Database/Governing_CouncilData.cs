using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using MySql.Data.MySqlClient;
using Telerik.Web;

/// <summary>
/// Summary description for Governing_CouncilData
/// </summary>
public class Governing_CouncilData
{
    public Governing_CouncilData()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    public Governing_CouncilData(int ids)
    {
        Connection connect = new Connection();
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@id", ids));
        using (DataSet ds = connect.GetDataset("select * from governing_council where id=@id", param))
        {
            if (ds.Tables[0].Rows.Count > 0)
            {
                HasValue = true;
                imagename = ds.Tables[0].Rows[0]["imagename"].ToString();
                name = ds.Tables[0].Rows[0]["name"].ToString();
                twitter = ds.Tables[0].Rows[0]["twitter"].ToString();
                linkdin = ds.Tables[0].Rows[0]["linkdin"].ToString();
                biodata = ds.Tables[0].Rows[0]["biodata"].ToString();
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
        connect.ExecStatement("UPDATE governing_council SET status=@status where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }

    public void update(int ids)
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@imagename", imagename));
        param.Add(new MySqlParameter("@name", name));
        param.Add(new MySqlParameter("@twitter", twitter));
        param.Add(new MySqlParameter("@linkdin", linkdin));
        param.Add(new MySqlParameter("@biodata", biodata));
        Connection connect = new Connection();
        connect.ExecStatement("UPDATE governing_council SET imagename=@imagename,name=@name,twitter=@twitter,linkdin=@linkdin,biodata=@biodata where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }
    public void Save()
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@imagename", imagename));
        param.Add(new MySqlParameter("@name", name));
        param.Add(new MySqlParameter("@twitter", twitter));
        param.Add(new MySqlParameter("@linkdin", linkdin));
        param.Add(new MySqlParameter("@biodata", biodata));
        Connection connect = new Connection();
        connect.ExecStatement("INSERT INTO governing_council(imagename,name,twitter,linkdin,biodata) VALUES(@imagename,@name,@twitter,@linkdin,@biodata)", param);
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
    public string twitter { get; set; }
    public string linkdin { get; set; }
    public string biodata { get; set; }
    public bool HasValue { get; set; }
}