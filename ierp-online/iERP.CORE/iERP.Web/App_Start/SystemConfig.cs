using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using iERP.Core;
using iERP.Services;

namespace iERP.Web
{
    public class SystemConfig : IConfig
    {
        private SystemConfig() { }

        private static SystemConfig instance;

        public static SystemConfig Config
        {
            get
            {
                if (instance == null)
                {
                    instance = new SystemConfig();
                }
                return instance;
            }
        }

        public Type UserService
        {
            get
            {
                return typeof(SystemUserService);
            }
        }

        public string Culture
        {
            get
            {
                return "vi-VN";
            }
        }

        public string ConfigUrl
        {
            get
            {
                return "~/Account/Config";
            }
        }
        public string AccessDeniedUrl { get; set; }
        public string SystemCode { get; set; }

        public string ConfigFilePath { get; set; }

        public string PathUpload { get; set; }

        public static void Register() {
            BaseConfig.Initialize(Config);
            BaseDatabase.DatabaseCenter = new Database()
            {
                DataSource = "172.25.128.110\\MSSQLSERVER2022",
                DataName = "iERP_CORE",
                UserId = "sa",
                Password = "Valqua@VN",
            };
        }
    }
}