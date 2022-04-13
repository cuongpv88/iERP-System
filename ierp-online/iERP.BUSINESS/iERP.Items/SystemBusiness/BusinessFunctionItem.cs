using iERP.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace iERP.Items
{
    public class BusinessFunctionItem : BusinessModuleItem, IFunction
    {
        public string ModuleCode { get; set; }
        public string ParentCode { get; set; }
        public bool IsGroup { get; set; }
        public string Url { get; set; }
        public Type Type { get; set; }
    }
}
