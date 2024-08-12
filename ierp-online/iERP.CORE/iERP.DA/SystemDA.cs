using iERP.Core;
using iERP.Base;
using System.Data.Entity;
namespace iERP.DAL
{
    /// <summary>
    /// 
    /// </summary>
    /// <typeparam name="TEntity"></typeparam>
    public class SystemBaseDA<TEntity> : BaseDA<TEntity> where TEntity : class
    {
        /// <summary>
        /// 
        /// </summary>
        public iERPDataEntities SystemContext
        {
            get
            {
                return (iERPDataEntities)Context;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public SystemBaseDA(DbContext context)
            : base(context)
        {
        }
        /// <summary>
        /// 
        /// </summary>
        public SystemBaseDA()
        {
            Context = new iERPDataEntities(BaseDatabase.GetConnectionString(BaseDatabase.GetDatabaseCenter()));
        }
    }
    /// <summary>
    /// 
    /// </summary>
    public class SystemCustomerDA : SystemBaseDA<SystemCustomer>
    {
        
    }
    /// <summary>
    /// 
    /// </summary>
    public class SystemActionDA : SystemBaseDA<SystemAction>{}
    /// <summary>
    /// 
    /// </summary>
    public class SystemFunctionDA : SystemBaseDA<SystemFunction>{}
    /// <summary>
    /// 
    /// </summary>
    public class SystemModuleDA : SystemBaseDA<SystemModule>{}
    /// <summary>
    /// 
    /// </summary>
    public class SystemUserDA : SystemBaseDA<SystemUser>{
        public SystemUserDA() {
            //Context = //BaseDatabase.GetDatabaseCenter<iERPDataEntities>();
        }
        public SystemUserDA(DbContext context) : base(context) { }
    }
    /// <summary>
    /// 
    /// </summary>
    public class SystemGroupDA: SystemBaseDA<SystemGroup>{}
    /// <summary>
    /// 
    /// </summary>
    public class SystemRoleDA : SystemBaseDA<SystemRole> {}
    /// <summary>
    /// 
    /// </summary>
    public class SystemOrganizationDA : SystemBaseDA<SystemOrganization> { }
    /// <summary>
    /// 
    /// </summary>
    public class SystemPermissionDA : SystemBaseDA<SystemPermission> { }
}
