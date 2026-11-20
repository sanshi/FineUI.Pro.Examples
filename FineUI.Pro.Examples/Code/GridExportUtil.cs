using System;
using System.Collections.Generic;
using System.IO;
using System.Text;
using System.Text.RegularExpressions;
using System.Web;

namespace FineUI.Pro.Examples
{
    /// <summary>
    /// 把普通渲染列的原始值转换成导出内容，例如性别 0 显示“女”、true 显示“√”、
    /// 日期显示 yyyy-MM-dd。客户端渲染器不会在导出时执行，不能直接把原始值写入文件。
    /// </summary>
    public static class GridExportUtil
    {
        public static void WriteHtmlAttachment(System.Web.UI.Page page, string table)
        {
            // 只把示例站自带的分组 PNG 写进文件，例如 /res/images/16/1.png。
            // 浏览器打开下载文件时不需要再访问示例站。
            var sources = new Dictionary<string, string>(StringComparer.Ordinal);
            table = Regex.Replace(table, @"(<img\b[^>]*?\bsrc="")([^""]+)("")", match =>
            {
                Match icon = Regex.Match(match.Groups[2].Value,
                    @"(?:^|/)res/images/16/([0-9]+\.png)(?:[?#].*)?$", RegexOptions.IgnoreCase);
                if (!icon.Success)
                {
                    return match.Value;
                }

                string fileName = icon.Groups[1].Value;
                if (!sources.TryGetValue(fileName, out string source))
                {
                    string path = page.Server.MapPath("~/res/images/16/" + fileName);
                    source = "data:image/png;base64," + Convert.ToBase64String(File.ReadAllBytes(path));
                    sources.Add(fileName, source);
                }

                return match.Groups[1].Value + source + match.Groups[3].Value;
            }, RegexOptions.IgnoreCase);

            page.Response.ClearContent();
            page.Response.AddHeader("Content-Disposition", "attachment; filename=myexcel.html");
            page.Response.ContentType = "text/html";
            page.Response.ContentEncoding = Encoding.UTF8;
            page.Response.Write("<!DOCTYPE html><html lang=\"zh-CN\"><head><meta charset=\"utf-8\">"
                + "<title>学生表格</title></head><body>" + table + "</body></html>");
            page.Response.End();
        }

        public static string GetCellHtml(GridRow row, GridColumn column, System.Web.UI.Page page)
        {
            object value = row.Values[column.ColumnIndex];
            string text = Convert.ToString(value);
            if (column is RowNumberField)
            {
                return (row.RowIndex + 1).ToString();
            }
            if (column is RenderCheckField)
            {
                return Convert.ToBoolean(value) ? "√" : "×";
            }

            RenderField field = column as RenderField;
            if (field != null)
            {
                if (field.RendererFunction == "renderGender")
                {
                    return text == "1" || text == "男" ? "男" : "女";
                }
                if (field.RendererFunction == "renderGroup" && !String.IsNullOrEmpty(text))
                {
                    string imagePath = PageContext.ResolveUrl("~/res/images/16/" + text + ".png");
                    string imageUrl = new Uri(page.Request.Url, imagePath).AbsoluteUri;
                    return String.Format("<img src=\"{0}\" />", HttpUtility.HtmlAttributeEncode(imageUrl));
                }
                if (field.RendererFunction == "renderMajor" && !String.IsNullOrEmpty(text))
                {
                    return String.Format("<a href=\"http://gsa.ustc.edu.cn/search?q={0}\">{1}</a>",
                        HttpUtility.UrlEncode(text), HttpUtility.HtmlEncode(text));
                }
                if (field.DataField == "LogTime" && !String.IsNullOrEmpty(text))
                {
                    text = Convert.ToDateTime(value).ToString(field.RendererArgument);
                }
            }
            return HttpUtility.HtmlEncode(text);
        }
    }
}
