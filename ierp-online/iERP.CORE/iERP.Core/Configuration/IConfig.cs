using System;

namespace iERP.Core
{
    /// <summary>
    /// Interface Config System
    /// </summary>
    public interface IConfig
    {
        /// <summary>
        /// 
        /// </summary>
        Type UserService { get; }
        /// <summary>
        /// 
        /// </summary>
        string Culture { get; }
        /// <summary>
        /// 
        /// </summary>
        string ConfigUrl { get; }
        /// <summary>
        /// 
        /// </summary>
        string ConfigFilePath { get; }// = "~/App_Data";
        /// <summary>
        /// 
        /// </summary>
        string SystemCode { get; }
        /// <summary>
        /// 
        /// </summary>
        string PathUpload { get; }
    }
}
