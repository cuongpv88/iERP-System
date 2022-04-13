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
    public class iERPCenterDA<TEntity> : BaseDA<TEntity> where TEntity : class
    {
        public iERPCenterEntities Repository
        {
            get
            {
                return (iERPCenterEntities)Context;
            }
        }
        public iERPCenterDA()
        {
            Context = BaseDbContext.Instance.GetDbContextCenter<iERPCenterEntities>();
        }
        public iERPCenterDA(DbContext context): base(context)
        {
        }
        public iERPCenterDA(iERP.Core.Database database)
        {
            Context = BaseDbContext.Instance.GetDbContext<iERPCenterEntities>(database);
        }
    }
}
