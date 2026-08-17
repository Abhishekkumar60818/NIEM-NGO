using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using MySql.Data.MySqlClient;

/// <summary>
/// Summary description for OurConceptData
/// </summary>
public class OurConceptData
{
    public OurConceptData()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    public OurConceptData(int ids)
    {
        Connection connect = new Connection();
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@id", ids));
        using (DataSet ds = connect.GetDataset("select * from ourconcept where id=@id", param))
        {
            if (ds.Tables[0].Rows.Count > 0)
            {
                HasValue = true;
                shortdescription = ds.Tables[0].Rows[0]["shortdescription"].ToString();
                description = ds.Tables[0].Rows[0]["description"].ToString();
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
        connect.ExecStatement("UPDATE ourconcept SET status=@status where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }

    public void update(int ids)
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@shortdescription", shortdescription));
        param.Add(new MySqlParameter("@description", description));
        Connection connect = new Connection();
        connect.ExecStatement("UPDATE ourconcept SET shortdescription=@shortdescription,description=@description where id=" + ids, param);
        connect.Dispose();
        connect = null;

    }
    public void Save()
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@shortdescription", shortdescription));
        param.Add(new MySqlParameter("@description", description));
        Connection connect = new Connection();
        connect.ExecStatement("INSERT INTO ourconcept(shortdescription,description) VALUES(@shortdescription,@description)", param);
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
    public string shortdescription { get; set; }
    public string description { get; set; }
    public bool HasValue { get; set; }
}