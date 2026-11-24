using System;
using System.Linq;
using System.Web;
using Newtonsoft.Json;


namespace FineUI.Pro.Examples.dropdownlist.autocomplete
{
    /// <summary>
    /// search 的摘要说明
    /// </summary>
    public class search : IHttpHandler
    {
        private static readonly string[] LANGUAGES = new string[]{
                "ActionScript",
                "AppleScript",
                "Asp",
                "BASIC",
                "C",
                "C++",
                "Clojure",
                "COBOL",
                "ColdFusion",
                "Erlang",
                "Fortran",
                "Groovy",
                "Haskell",
                "Java",
                "JavaScript",
                "Lisp",
                "Perl",
                "PHP",
                "Python",
                "Ruby",
                "Scala",
                "Scheme"
        };

        public void ProcessRequest(HttpContext context)
        {
            string query = context.Request.QueryString["query"] ?? String.Empty;
            string selectedValues = context.Request.QueryString["selectedValues"];
            var matches = LANGUAGES.AsEnumerable();
            if (selectedValues != null)
            {
                string[] selected = JsonConvert.DeserializeObject<string[]>(selectedValues);
                matches = matches.Where(language => selected.Contains(language));
            }
            else
            {
                matches = matches.Where(language => language.IndexOf(query, StringComparison.OrdinalIgnoreCase) >= 0);
            }

            context.Response.ContentType = "application/json";
            context.Response.Write(JsonConvert.SerializeObject(matches.Select(language => new { value = language, text = language })));
        }

        public bool IsReusable
        {
            get
            {
                return false;
            }
        }
    }
}