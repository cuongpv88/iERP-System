using iERP.Base;
using iERP.Core;
using System;
using System.Collections.Generic;
using System.Data.Entity;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace iERP.DA
{
    public class ModuleDA : iERPCenterDA<CenterModule> {
        public ModuleDA() { }
        public ModuleDA(DbContext context) : base(context) { }
    }
}
