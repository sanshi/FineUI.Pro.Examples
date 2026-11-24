using Newtonsoft.Json;
using System.Web;
using System;
using System.Collections.Generic;
using System.Linq;

namespace FineUI.Pro.Examples.dropdownlist.autocomplete
{
    public class projectsearch : IHttpHandler
    {
        public void ProcessRequest(HttpContext context)
        {
            if (context.Request.HttpMethod != "GET")
            {
                context.Response.StatusCode = 405;
                return;
            }
            string query = context.Request.QueryString["query"];
            string selectedValues = context.Request.QueryString["selectedValues"];
            var projects = new[]
            {
                new { value = "jquery", text = "jQuery", description = "the write less, do more, JavaScript library" },
                new { value = "jquery-ui", text = "jQuery UI", description = "the official user interface library for jQuery" },
                new { value = "sizzlejs", text = "Sizzle JS", description = "a pure-JavaScript CSS selector engine" }
            };
            var matches = projects.AsEnumerable();

            // 输入文字时搜索名称和说明；回显已有值时只匹配项目编号。
            if (selectedValues != null)
            {
                string[] values;
                try
                {
                    values = JsonConvert.DeserializeObject<string[]>(selectedValues);
                }
                catch (JsonException)
                {
                    context.Response.StatusCode = 400;
                    return;
                }
                matches = matches.Where(project => values != null && values.Contains(project.value));
            }
            else
            {
                string keyword = query ?? String.Empty;
                matches = matches.Where(project =>
                    project.text.IndexOf(keyword, StringComparison.OrdinalIgnoreCase) >= 0 ||
                    project.description.IndexOf(keyword, StringComparison.OrdinalIgnoreCase) >= 0);
            }

            var candidates = matches.Select(project => new
            {
                project.value,
                project.text,
                attrs = new Dictionary<string, string> { { "data-description", project.description } }
            });
            context.Response.ContentType = "application/json";
            context.Response.Write(JsonConvert.SerializeObject(candidates));
        }

        public bool IsReusable
        {
            get { return false; }
        }
    }
}
