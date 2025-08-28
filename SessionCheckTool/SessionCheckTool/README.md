# ASP.NET WebForms 세션 체크 툴

이 폴더를 그대로 IIS 웹사이트/가상디렉터리로 게시하면 바로 동작합니다. (대상 서버 .NET Framework 4.7.2 기준)

## 사용법
1. IIS에서 **응용 프로그램 풀** .NET CLR v4.0, **관리 파이프라인** 통합 모드로 생성
2. 응용 프로그램(가상 디렉터리) 만들고 이 폴더 경로를 지정
3. 브라우저에서 `/Default.aspx` 접속
4. 5초마다 `Ping.aspx`가 호출되어 세션이 유지되는지 표시
5. 세션이 끊기면 `App_Data/Logs/session.log`에 기록됨
6. `/Diag.ashx`로 요청/헤더/쿠키/서버변수 진단 확인

## 서버쪽 확인 포인트 (둘 다 끊길 때)
- **세션 스토리지**: InProc인지(StateServer/SQLServer)인지. (본 툴은 InProc 기준)
- **앱풀 재순환**: 고급 설정의 *일정 시간(분)*, 메모리/CPU 임계치로 인해 재시작이 자주 되는지
- **Idle Time-out**: 유휴시간 제한이 짧으면 세션처럼 느껴질 수 있음
- **웹팜/로드밸런서**: 스티키 세션(ARR Affinity) 미설정 또는 쿠키가 차단되는 경우
- **쿠키 SameSite**: 크로스도메인 프록시를 통과 시 `SameSite=None; Secure` 필요
- **프로세스 아이덴티티**: 파일 로그 쓰기 권한 (App_Data/Logs)

## 프로그램쪽 확인 포인트 (툴은 정상인데 앱만 끊길 때)
- **Session.Abandon() / Clear()** 호출 여부
- **쿠키 이름 충돌** (`ASP.NET_SessionId`, FormsAuth 쿠키 등)
- **Response.Redirect(..., endResponse: true)** 남발로 세션 고정 쿠키 초기화
- **서브도메인/경로** 쿠키 Path/Domain 불일치
- **쿠키 Secure/HttpOnly/SameSite** 설정 차이

## 빌드/배포
- WebSite 형태라 *별도 솔루션 없이* 파일만 복사해도 동작합니다.
- .NET Framework 4.7.2가 설치된 서버에서 테스트했습니다.
- 로그: `/App_Data/Logs/session.log` (필요시 IIS_IUSRS 쓰기 권한 확인)