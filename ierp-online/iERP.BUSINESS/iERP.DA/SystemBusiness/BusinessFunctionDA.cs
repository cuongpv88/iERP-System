using iERP.Base;
using iERP.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace iERP.DA
{
    public class BusinessFunctionDA : iERPBusinessDA<BusinessFunction>
    {
        public BusinessFunctionDA() { }
        public BusinessFunctionDA(Database database):base(database) { }
    }
}
