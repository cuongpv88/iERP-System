using iERP.Base;
using System;
using System.Collections.Generic;
using System.Data.Entity;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace iERP.DA
{
    public class ActionDA : iERPCenterDA<CenterAction>
    {
        public ActionDA() { }
        public ActionDA(DbContext context) : base(context) { }
    }
}
