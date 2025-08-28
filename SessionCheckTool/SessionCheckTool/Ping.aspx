<%@ Page Language="C#" AutoEventWireup="true" %>
<%@ Import Namespace="System.Web.Script.Serialization" %>
<%
    Response.ContentType = "application/json; charset=utf-8";
    var js = new JavaScriptSerializer();
    bool alive = (Session != null && Session["StartTime"] != null);
    int ping = 0;
    if (alive)
    {
        if (Session["PingCount"] == null) Session["PingCount"] = 0;
        Session["PingCount"] = (int)Session["PingCount"] + 1;
        ping = (int)Session["PingCount"];
    }
    var payload = new {
        sessionAlive = alive,
        serverTime = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"),
        pingCount = ping,
        sessionId = Session != null ? Session.SessionID : null
    };
    Response.Write(js.Serialize(payload));

    // When session is unexpectedly null, append a log for correlation
    if (!alive)
    {
        try {
            var path = Server.MapPath("~/App_Data/Logs/session.log");
            System.IO.File.AppendAllText(path, DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss.fff") + " | Ping: session LOST\r\n");
        } catch {}
    }
%>