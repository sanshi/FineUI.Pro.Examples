using System;
using System.Web;
using System.Linq;
using FineUI.Pro.Examples.Code;

namespace FineUI.Pro.Examples.dropdownlist
{
    public class DataUrlData : IHttpHandler
    {
        public bool IsReusable { get { return false; } }

        public void ProcessRequest(HttpContext context)
        {
            context.Response.ContentType = "application/json; charset=utf-8";
            string scenario = context.Request["scenario"];
            if (scenario == "slow")
            {
                System.Threading.Thread.Sleep(800);
            }
            if (scenario == "empty")
            {
                context.Response.Write("{\"recordCount\":0,\"data\":[]}");
                return;
            }
            if (scenario == "retry")
            {
                string caseId = context.Request["caseId"];
                Guid parsed;
                if (!Guid.TryParseExact(caseId, "N", out parsed))
                {
                    context.Response.StatusCode = 400;
                    context.Response.Write("演示编号无效。");
                    return;
                }
                string cookiePrefix = "fineui-dropdown-retry-";
                string cookieName = cookiePrefix + caseId;
                HttpCookie marker = context.Request.Cookies[cookieName];
                if (marker == null || marker.Value != "1")
                {
                    // 页签之间的演示互不覆盖；清理旧标记并设置短期过期，不累积访问者状态。
                    var previous = context.Request.Cookies.AllKeys.Where(name => name != null
                        && name.StartsWith(cookiePrefix, StringComparison.Ordinal) && name.Length == cookiePrefix.Length + 32).ToList();
                    for (int index = 0; index < previous.Count - 7; index++)
                    {
                        context.Response.Cookies.Add(new HttpCookie(previous[index], "")
                        {
                            Path = context.Request.Path, Expires = DateTime.UtcNow.AddDays(-1), HttpOnly = true
                        });
                    }
                    context.Response.Cookies.Add(new HttpCookie(cookieName, "1")
                    {
                        HttpOnly = true, Path = context.Request.Path, Expires = DateTime.UtcNow.AddMinutes(5),
                        SameSite = SameSiteMode.Lax
                    });
                    context.Response.StatusCode = 503;
                    context.Response.TrySkipIisCustomErrors = true;
                    context.Response.Write("模拟首次请求失败，请重试。");
                    return;
                }
            }
            int pageIndex;
            int pageSize;
            Int32.TryParse(context.Request["pageIndex"], out pageIndex);
            Int32.TryParse(context.Request["pageSize"], out pageSize);
            try
            {
                var data = DataUrlCustomers.Query(context.Request["query"], pageIndex, pageSize > 0 ? pageSize : 50,
                    context.Request["selectedValues"], context.Request["basic"] == "true", context.Request["source"], context.Request["region"]);
                context.Response.Write(Newtonsoft.Json.JsonConvert.SerializeObject(data));
            }
            catch (Exception exception) when (exception is ArgumentException || exception is Newtonsoft.Json.JsonException)
            {
                context.Response.StatusCode = 400;
                context.Response.Write("客户查询参数不正确。");
            }
        }
    }
}
