<%@ WebHandler Language="C#" Class="Diag" %>
using System;
using System.Web;
using System.Text;

public class Diag : IHttpHandler, System.Web.SessionState.IRequiresSessionState
{
    public void ProcessRequest(HttpContext context)
    {
        context.Response.ContentType = "text/plain; charset=utf-8";
        var sb = new StringBuilder();
        sb.AppendLine("=== Session/Request Diagnostics ===");
        sb.AppendLine("Server Time: " + DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss.fff"));
        sb.AppendLine("SessionID: " + (context.Session != null ? context.Session.SessionID : "null"));
        sb.AppendLine("SessionAlive: " + (context.Session != null && context.Session["StartTime"] != null));
        sb.AppendLine("MachineName: " + Environment.MachineName);
        sb.AppendLine("AppDomain: " + AppDomain.CurrentDomain.FriendlyName);
        sb.AppendLine("ProcessUser: " + Environment.UserName);
        sb.AppendLine();
        sb.AppendLine("[Request Url] " + context.Request.Url);
        sb.AppendLine("[Method] " + context.Request.HttpMethod);
        sb.AppendLine("[Client IP] " + context.Request.UserHostAddress);
        sb.AppendLine("[X-Forwarded-For] " + context.Request.Headers["X-Forwarded-For"]);
        sb.AppendLine("[ARR-DisableSessionAffinity] " + context.Request.Headers["ARR-DisableSessionAffinity"]);
        sb.AppendLine();

        sb.AppendLine("Headers:");
        foreach (var k in context.Request.Headers.AllKeys)
            sb.AppendLine("  " + k + ": " + context.Request.Headers[k]);

        sb.AppendLine();
        sb.AppendLine("Cookies:");
        foreach (string k in context.Request.Cookies.AllKeys)
        {
            var c = context.Request.Cookies[k];
sb.AppendLine(string.Format(
    "  {0} = {1}; Domain={2}; Path={3}; Secure={4}; HttpOnly={5}; SameSite={6}",
    c.Name, c.Value, c.Domain, c.Path, c.Secure, c.HttpOnly, c.SameSite
));
        }

        context.Response.Write(sb.ToString());
    }

    public bool IsReusable { get { return false; } }
}