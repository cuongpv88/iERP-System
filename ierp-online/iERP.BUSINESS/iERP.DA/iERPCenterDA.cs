using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using iERP.Core;
using System.Data.Entity;
using System.Data.Entity.Core.Objects;
using System.Data.Entity.Infrastructure;
using System.Web;
using System.Collections;
using iERP.Base;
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
    }
}
