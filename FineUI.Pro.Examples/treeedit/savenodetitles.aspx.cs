using System;
using Newtonsoft.Json.Linq;

namespace FineUI.Pro.Examples.treeedit
{
    public partial class Save : PageBase
    {
        private JObject Current => Session["TreeEdit.Changes"] as JObject ?? TreeDemoState.Initial(false);

        public string SavedStateJson => TreeDemoState.ForScript(Current);

        protected void Page_CustomEvent(object sender, CustomEventArgs e)
        {
            if (e.EventName != "SaveTreeChanges")
            {
                return;
            }
            var value = e.EventArgumentsAsJObject?["version"];
            int version = value?.Type == JTokenType.Integer && int.TryParse(value.ToString(), out int parsed) ? parsed : -1;
            var current = Current;
            var changes = Tree1.GetModifiedData();
            const string lastKey = "TreeEdit.LastChanges";
            var next = TreeDemoState.Apply(current, changes, version, false, Session[lastKey] as JObject);
            if (next != null)
            {
                if ((int)next["version"] != (int)current["version"])
                {
                    Session[lastKey] = changes.DeepClone();
                }
                Session["TreeEdit.Changes"] = next;
            }
            int confirmedVersion = next == null ? -1 : (int)next["version"];
            PageContext.RegisterStartupScript("completeTreeSave(" + confirmedVersion + ");");
        }
    }
}
