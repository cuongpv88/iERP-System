using System;
using System.Reflection;

namespace iERP.Core
{
    /// <summary>
    /// Configuration System
    /// </summary>
    public class BaseConfig
    {
        /// <summary>
        /// 
        /// </summary>
        internal static Assembly System;
        /// <summary>
        /// 
        /// </summary>
        internal static string Culture;
        /// <summary>
        /// 
        /// </summary>
        internal static Type UserService;
        /// <summary>
        /// 
        /// </summary>
        internal static string ConfigUrl;
        /// <summary>
        /// 
        /// </summary>
        internal static string SystemCode;
        /// <summary>
        /// 
        /// </summary>
        internal static string AccessDeniedUrl;
        /// <summary>
        /// 
        /// </summary>
        internal static string AccessDeniedScript;
        /// <summary>
        /// 
        /// </summary>
        internal static string ConfigFilePath;
        /// <summary>
        /// 
        /// </summary>
        internal static string PathUpload;

        /// <summary>
        /// Initialize Configs System
        /// </summary>
        public static void Initialize(IConfig config)
        {
            System = config.GetType().Assembly;
            UserService = config.UserService;
            Culture = config.Culture;
            ConfigUrl = config.ConfigUrl;
            ConfigFilePath = config.ConfigFilePath;
            SystemCode = config.SystemCode;
            PathUpload = config.PathUpload;
        }
        /// <summary>
        /// 
        /// </summary>
        /// <param name="url"></param>
        public static void SetAccessDeniedUrl(string url)
        {
            AccessDeniedUrl = url;
        }
        /// <summary>
        /// 
        /// </summary>
        /// <param name="script"></param>
        public static void SetAccessDeniedScript(string script)
        {
            AccessDeniedScript = script;
        }
        /// <summary>
        /// 
        /// </summary>
        /// <param name="database"></param>
        public static void SetDatabaseCenter(Database database)
        {
            BaseDatabase.DatabaseCenter = database;
        }
        /// <summary>
        /// 
        /// </summary>
        /// <param name="database"></param>
        public static void SetDatabaseByCode(Database database)
        {
            BaseDatabase.DatabaseByCode = database;
        }
        /// <summary>
        /// 
        /// </summary>
        /// <param name="pathUpload"></param>
        public static void SetPathUpload(string pathUpload)
        {
            PathUpload = pathUpload;
        }
    }
}
