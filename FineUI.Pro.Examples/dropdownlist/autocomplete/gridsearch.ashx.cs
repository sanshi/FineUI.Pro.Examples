using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Newtonsoft.Json;

namespace FineUI.Pro.Examples.dropdownlist.autocomplete
{
    public class gridsearch : IHttpHandler
    {
        public void ProcessRequest(HttpContext context)
        {
            string query = context.Request.QueryString["query"] ?? String.Empty;
            string selectedValues = context.Request.QueryString["selectedValues"];
            IEnumerable<DataRow> rows = DataSourceUtil.GetDataTable2().Rows.Cast<DataRow>();
            if (selectedValues != null)
            {
                string[] selected = JsonConvert.DeserializeObject<string[]>(selectedValues);
                rows = rows.Where(row => selected.Contains(row["Id"].ToString()));
            }
            else
            {
                rows = rows.Where(row => row["Name"].ToString().IndexOf(query, StringComparison.OrdinalIgnoreCase) >= 0);
            }

            // 姓名用于显示，编号可区分同名学生；选择时从 attrs 读取其余列，一次查询即可填好整行。
            var students = rows.Select(row => new
            {
                value = row["Id"].ToString(),
                text = (string)row["Name"],
                attrs = new
                {
                    gender = (int)row["Gender"],
                    entranceYear = (int)row["EntranceYear"],
                    entranceDate = (string)row["EntranceDate"],
                    atSchool = (bool)row["AtSchool"],
                    major = (string)row["Major"]
                }
            });
            context.Response.ContentType = "application/json";
            context.Response.Write(JsonConvert.SerializeObject(students));
        }

        public bool IsReusable
        {
            get { return false; }
        }
    }
}
