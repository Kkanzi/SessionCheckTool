using System;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["StartTime"] == null)
        {
            Session["StartTime"] = DateTime.Now;
        }

        lblSessionId.Text = Session.SessionID;
        lblStartTime.Text = Session["StartTime"].ToString();
        lblMachine.Text = Environment.MachineName;
        lblAppDomain.Text = AppDomain.CurrentDomain.FriendlyName;
        lblUser.Text = Environment.UserName;
    }
}