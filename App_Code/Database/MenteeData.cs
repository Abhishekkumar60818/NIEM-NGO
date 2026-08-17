using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using MySql.Data.MySqlClient;

/// <summary>
/// Summary description for MenteeData
/// </summary>
public class MenteeData
{
    public MenteeData()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    public MenteeData(int ids)
    {
        Connection connect = new Connection();
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@id", ids));
        using (DataSet ds = connect.GetDataset("select * from mentee where id=@id", param))
        {
            if (ds.Tables[0].Rows.Count > 0)
            {
                HasValue = true;
                dates = DateTime.Parse(ds.Tables[0].Rows[0]["dates"].ToString());
                name = ds.Tables[0].Rows[0]["name"].ToString();
                email = ds.Tables[0].Rows[0]["email"].ToString();
                mobile = ds.Tables[0].Rows[0]["mobile"].ToString();
                startupname = ds.Tables[0].Rows[0]["startupname"].ToString();
                legalentityname = ds.Tables[0].Rows[0]["legalentityname"].ToString();
                residentialaddress = ds.Tables[0].Rows[0]["residentialaddress"].ToString();
                website = ds.Tables[0].Rows[0]["website"].ToString();
                totalnumberofemployees = ds.Tables[0].Rows[0]["totalnumberofemployees"].ToString();
                uploadpitchdeck = ds.Tables[0].Rows[0]["uploadpitchdeck"].ToString();
                revenue = ds.Tables[0].Rows[0]["revenue"].ToString();
                whatinspiredyoutostartabusiness = ds.Tables[0].Rows[0]["whatinspiredyoutostartabusiness"].ToString();
                whatisyourtargetmarket = ds.Tables[0].Rows[0]["whatisyourtargetmarket"].ToString();
                howdoyoucreatevalueforyourcustomers = ds.Tables[0].Rows[0]["howdoyoucreatevalueforyourcustomers"].ToString();
                salesprojection = ds.Tables[0].Rows[0]["salesprojection"].ToString();
                whydoyouthinkyouneedmentorship = ds.Tables[0].Rows[0]["whydoyouthinkyouneedmentorship"].ToString();
                expectationsfromniem = ds.Tables[0].Rows[0]["expectationsfromniem"].ToString();
                currentchallenges = ds.Tables[0].Rows[0]["currentchallenges"].ToString();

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
    public MenteeData(string mobiles,string mails)
    {
        Connection connect = new Connection();
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@email", mails));
        param.Add(new MySqlParameter("@mobile", mobiles));
        using (DataSet ds = connect.GetDataset("select * from mentee where email=@email and mobile=@mobile order by id desc limit 1", param))
        {
            if (ds.Tables[0].Rows.Count > 0)
            {
                HasValue = true;
                dates = DateTime.Parse(ds.Tables[0].Rows[0]["dates"].ToString());
                name = ds.Tables[0].Rows[0]["name"].ToString();
                email = ds.Tables[0].Rows[0]["email"].ToString();
                mobile = ds.Tables[0].Rows[0]["mobile"].ToString();
                startupname = ds.Tables[0].Rows[0]["startupname"].ToString();
                legalentityname = ds.Tables[0].Rows[0]["legalentityname"].ToString();
                residentialaddress = ds.Tables[0].Rows[0]["residentialaddress"].ToString();
                website = ds.Tables[0].Rows[0]["website"].ToString();
                totalnumberofemployees = ds.Tables[0].Rows[0]["totalnumberofemployees"].ToString();
                uploadpitchdeck = ds.Tables[0].Rows[0]["uploadpitchdeck"].ToString();
                revenue = ds.Tables[0].Rows[0]["revenue"].ToString();
                whatinspiredyoutostartabusiness = ds.Tables[0].Rows[0]["whatinspiredyoutostartabusiness"].ToString();
                whatisyourtargetmarket = ds.Tables[0].Rows[0]["whatisyourtargetmarket"].ToString();
                howdoyoucreatevalueforyourcustomers = ds.Tables[0].Rows[0]["howdoyoucreatevalueforyourcustomers"].ToString();
                salesprojection = ds.Tables[0].Rows[0]["salesprojection"].ToString();
                whydoyouthinkyouneedmentorship = ds.Tables[0].Rows[0]["whydoyouthinkyouneedmentorship"].ToString();
                expectationsfromniem = ds.Tables[0].Rows[0]["expectationsfromniem"].ToString();
                currentchallenges = ds.Tables[0].Rows[0]["currentchallenges"].ToString();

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
        connect.ExecStatement("UPDATE mentee SET status=@status where id=" + ids, param);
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
        param.Add(new MySqlParameter("@startupname", startupname));
        param.Add(new MySqlParameter("@legalentityname", legalentityname));
        param.Add(new MySqlParameter("@residentialaddress", residentialaddress));
        param.Add(new MySqlParameter("@website", website));
        param.Add(new MySqlParameter("@totalnumberofemployees", totalnumberofemployees));
        param.Add(new MySqlParameter("@uploadpitchdeck", uploadpitchdeck));
        param.Add(new MySqlParameter("@revenue", revenue));
        param.Add(new MySqlParameter("@whatinspiredyoutostartabusiness", whatinspiredyoutostartabusiness));
        param.Add(new MySqlParameter("@whatisyourtargetmarket", whatisyourtargetmarket));
        param.Add(new MySqlParameter("@howdoyoucreatevalueforyourcustomers", howdoyoucreatevalueforyourcustomers));
        param.Add(new MySqlParameter("@salesprojection", salesprojection));
        param.Add(new MySqlParameter("@whydoyouthinkyouneedmentorship", whydoyouthinkyouneedmentorship));
        param.Add(new MySqlParameter("@expectationsfromniem", expectationsfromniem));
        param.Add(new MySqlParameter("@currentchallenges", currentchallenges));
        Connection connect = new Connection();
        connect.ExecStatement("INSERT INTO mentee(dates,name,email,mobile,startupname,legalentityname,residentialaddress,website,totalnumberofemployees,uploadpitchdeck,revenue,whatinspiredyoutostartabusiness,whatisyourtargetmarket,howdoyoucreatevalueforyourcustomers,salesprojection,whydoyouthinkyouneedmentorship,expectationsfromniem,currentchallenges) VALUES(@dates,@name,@email,@mobile,@startupname,@legalentityname,@residentialaddress,@website,@totalnumberofemployees,@uploadpitchdeck,@revenue,@whatinspiredyoutostartabusiness,@whatisyourtargetmarket,@howdoyoucreatevalueforyourcustomers,@salesprojection,@whydoyouthinkyouneedmentorship,@expectationsfromniem,@currentchallenges)", param);
        connect.Dispose();
        connect = null;
    }
    public void SaveStep1()
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@dates", dates));
        param.Add(new MySqlParameter("@name", name));
        param.Add(new MySqlParameter("@email", email));
        param.Add(new MySqlParameter("@mobile", mobile));
        param.Add(new MySqlParameter("@startupname", startupname));
        
        Connection connect = new Connection();
        connect.ExecStatement("INSERT INTO mentee(dates,name,email,mobile,startupname) VALUES(@dates,@name,@email,@mobile,@startupname)", param);
        connect.Dispose();
        connect = null;
    }
    public void SaveStep2(int ids)
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@legalentityname", legalentityname));
        param.Add(new MySqlParameter("@residentialaddress", residentialaddress));
        param.Add(new MySqlParameter("@website", website));
        param.Add(new MySqlParameter("@totalnumberofemployees", totalnumberofemployees));
        param.Add(new MySqlParameter("@uploadpitchdeck", uploadpitchdeck));
        param.Add(new MySqlParameter("@revenue", revenue));
        
        Connection connect = new Connection();
        connect.ExecStatement("UPDATE mentee SET legalentityname=@legalentityname,residentialaddress=@residentialaddress,website=@website,totalnumberofemployees=@totalnumberofemployees,uploadpitchdeck=@uploadpitchdeck,revenue=@revenue where id=" + ids, param);
        connect.Dispose();
        connect = null;
    }
    public void SaveStep3(int ids)
    {
        List<MySqlParameter> param = new List<MySqlParameter>();
        param.Add(new MySqlParameter("@whatinspiredyoutostartabusiness", whatinspiredyoutostartabusiness));
        param.Add(new MySqlParameter("@whatisyourtargetmarket", whatisyourtargetmarket));
        param.Add(new MySqlParameter("@howdoyoucreatevalueforyourcustomers", howdoyoucreatevalueforyourcustomers));
        param.Add(new MySqlParameter("@salesprojection", salesprojection));
        param.Add(new MySqlParameter("@whydoyouthinkyouneedmentorship", whydoyouthinkyouneedmentorship));
        param.Add(new MySqlParameter("@expectationsfromniem", expectationsfromniem));
        param.Add(new MySqlParameter("@currentchallenges", currentchallenges));
        Connection connect = new Connection();
        connect.ExecStatement("UPDATE mentee SET whatinspiredyoutostartabusiness=@whatinspiredyoutostartabusiness,whatisyourtargetmarket=@whatisyourtargetmarket,howdoyoucreatevalueforyourcustomers=@howdoyoucreatevalueforyourcustomers,salesprojection=@salesprojection,whydoyouthinkyouneedmentorship=@whydoyouthinkyouneedmentorship,expectationsfromniem=@expectationsfromniem,currentchallenges=@currentchallenges where id=" + ids, param);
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
    public string startupname { get; set; }
    public string legalentityname { get; set; }
    public string residentialaddress { get; set; }
    public string website { get; set; }
    public string totalnumberofemployees { get; set; }
    public string uploadpitchdeck { get; set; }
    public string revenue { get; set; }
    public string whatinspiredyoutostartabusiness { get; set; }
    public string whatisyourtargetmarket { get; set; }
    public string howdoyoucreatevalueforyourcustomers { get; set; }
    public string salesprojection { get; set; }
    public string whydoyouthinkyouneedmentorship { get; set; }
    public string expectationsfromniem { get; set; }
    public string currentchallenges { get; set; }
    public bool HasValue { get; set; }
}