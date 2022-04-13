using iERP.Base;
using System;
using System.Collections.Generic;
using System.Data.Entity;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace iERP.DA
{
    public class FunctionDA : iERPCenterDA<CenterFunction>
    {
        public FunctionDA() { }
        public FunctionDA(DbContext context) : base(context) { }
    }
}
