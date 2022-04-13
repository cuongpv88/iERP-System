using iERP.Core;
using System;
using System.Collections.Generic;
using System.Data.Entity;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace iERP.Base
{
    public partial class iERPDataEntities 
    {
        //public iERPDataEntities() { }
        public iERPDataEntities(string nameOrConnectionString)
            : base(nameOrConnectionString)
        {
        }
    }
}
