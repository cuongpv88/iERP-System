using iERP.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace iERP.Items
{
    public class CenterActionItem : CenterSystemItem, IAction
    {
        public string FunctionCode { get; set; }
        public string ModuleCode { get; set; }
        public bool IsEnable { get; set; }
    }
}
