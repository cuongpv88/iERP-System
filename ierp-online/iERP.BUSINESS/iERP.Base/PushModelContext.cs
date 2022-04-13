using iERP.Core;
using System;
using System.Collections.Generic;
using System.Data.Entity;
using System.Data.Entity.ModelConfiguration.Conventions;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace iERP.Base
{
    public partial class iERPBusinessEntities
    {
        //protected override void OnModelCreating(DbModelBuilder modelBuilder)
        //{
        //    modelBuilder.Conventions.Remove<OneToManyCascadeDeleteConvention>();
        //    modelBuilder.Conventions.Remove<ManyToManyCascadeDeleteConvention>();
        //} 
        public iERPBusinessEntities(string nameOrConnectionString)
            : base(nameOrConnectionString)
        {
        }
        
    }
    public partial class iERPCenterEntities 
    {
        public iERPCenterEntities(string nameOrConnectionString)
            : base(nameOrConnectionString)
        {
        }
    }
}
