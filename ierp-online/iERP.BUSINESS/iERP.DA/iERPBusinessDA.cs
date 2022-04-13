using iERP.Core;
using iERP.Base;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data.Entity;

namespace iERP.DA
{
    public class iERPBusinessDA<TEntity> : BaseDA<TEntity> where TEntity : class 
    {
        public iERPBusinessEntities Repository
        {
            get
            {
                return (iERP.Base.iERPBusinessEntities)Context;
            }
        }
        public iERPBusinessDA()
        {
            Context = BaseDbContext.Instance.GetDbContextByCode<iERPBusinessEntities>();
        }
        public iERPBusinessDA(DbContext context): base(context)
        {
        }
        public iERPBusinessDA(iERP.Core.Database database) 
        {
            Context = BaseDbContext.Instance.GetDbContext<iERPBusinessEntities>(database);
        }
    }
}
