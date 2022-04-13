using iERP.Base;
using iERP.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace iERP.DA
{
    public class BusinessActionDA : iERPBusinessDA<BusinessAction>
    {
        public BusinessActionDA() { }
        public BusinessActionDA(Database database):base(database) { }
    }
}
