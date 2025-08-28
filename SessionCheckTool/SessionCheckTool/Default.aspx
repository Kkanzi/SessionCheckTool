<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" ResponseEncoding="utf-8" Culture="ko-KR" UICulture="ko-KR" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>세션 체크 툴 (WebForms)</title>
    <meta http-equiv="Cache-Control" content="no-store, no-cache, must-revalidate" />
    <meta http-equiv="Pragma" content="no-cache" />
    <meta http-equiv="Expires" content="0" />
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; }
        .card { border: 1px solid #ddd; border-radius: 10px; padding: 16px; margin-bottom: 16px; }
        .grid { display: grid; grid-template-columns: 200px 1fr; gap: 8px; }
        .mono { font-family: Consolas, monospace; }
        .ok { color: #0a7; font-weight: bold; }
        .bad { color: #d33; font-weight: bold; }
        #log { white-space: pre; background:#fafafa; border:1px solid #eee; padding:10px; height:160px; overflow:auto; }
        .btn { padding:8px 12px; border:1px solid #888; border-radius:8px; background:#f4f4f4; cursor:pointer; }
    </style>
    <script type="text/javascript">
        var timer = null;
        function pingServer() {
            fetch("Ping.aspx", { cache: "no-store", credentials: "same-origin" })
                .then(res => res.json())
                .then(j => {
                    const s = document.getElementById("status");
                    s.className = j.sessionAlive ? "ok" : "bad";
                    s.textContent = j.sessionAlive ? "세션 유지중" : "세션 끊김";
                    document.getElementById("serverTime").textContent = j.serverTime;
                    document.getElementById("pingCount").textContent = j.pingCount;
                    const log = document.getElementById("log");
                    log.textContent = (new Date().toLocaleTimeString()) + " - " + (j.sessionAlive ? "OK" : "LOST") + "\n" + log.textContent;
                }).catch(err => {
                    const log = document.getElementById("log");
                    log.textContent = (new Date().toLocaleTimeString()) + " - fetch error: " + err + "\n" + log.textContent;
                });
        }
        function start() {
            if (timer) clearInterval(timer);
            pingServer();
            timer = setInterval(pingServer, 5000);
        }
        function stopTimer() { if (timer) clearInterval(timer); }
        window.addEventListener("load", start);
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <h2>세션 체크 툴 (WebForms)</h2>
        <div class="card">
            <div class="grid">
                <div>세션 ID</div><div class="mono"><asp:Label ID="lblSessionId" runat="server" /></div>
                <div>세션 시작시간</div><div><asp:Label ID="lblStartTime" runat="server" /></div>
                <div>서버 시간</div><div><span id="serverTime">-</span></div>
                <div>서버 머신</div><div><asp:Label ID="lblMachine" runat="server" /></div>
                <div>AppDomain</div><div><asp:Label ID="lblAppDomain" runat="server" /></div>
                <div>프로세스 사용자</div><div><asp:Label ID="lblUser" runat="server" /></div>
                <div>Ping 카운트</div><div><span id="pingCount">0</span></div>
                <div>상태</div><div><span id="status" class="bad">확인중...</span></div>
            </div>
            <div style="margin-top:12px;">
                <button type="button" class="btn" onclick="start()">시작</button>
                <button type="button" class="btn" onclick="stopTimer()">중지</button>
                <a class="btn" href="Diag.ashx" target="_blank">진단(헤더/서버변수)</a>
                <a class="btn" href="App_Data/Logs/session.log" target="_blank">로그 보기</a>
            </div>
        </div>

        <div class="card">
            <div>실시간 로그</div>
            <div id="log"></div>
        </div>
    </form>
</body>
</html>