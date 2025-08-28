<%@ Application Language="C#" %>
<script runat="server">
    void Application_Start(object sender, EventArgs e)
    {
        // App start
    }

    void Session_Start(object sender, EventArgs e)
    {
        Session["StartTime"] = DateTime.Now;
        Session["PingCount"] = 0;
        Log("Session_Start: " + Session.SessionID);
    }

    void Application_BeginRequest(object sender, EventArgs e)
    {
        // Lightweight heartbeat log (once per minute max) could be added if needed
    }

    void Application_EndRequest(object sender, EventArgs e)
    {
        // no-op
    }

    void Application_Error(object sender, EventArgs e)
    {
        Exception ex = Server.GetLastError();
        Log("Application_Error: " + ex);
    }

    void Session_End(object sender, EventArgs e)
    {
        // Fires only for InProc session mode
        Log("Session_End: " + Session.SessionID);
    }

    private void Log(string msg)
    {
        try
        {
            var path = Server.MapPath("~/App_Data/Logs/session.log");
            System.IO.Directory.CreateDirectory(System.IO.Path.GetDirectoryName(path));
            System.IO.File.AppendAllText(path,
                DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss.fff") + " | " + msg + Environment.NewLine);
        }
        catch { /* ignore logging failures */ }
    }
</script>