using iERP.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using Ext.Net;
using Ext.Net.MVC;
using iERP.Items;
using iERP.Services;
using iERP.Utilities;

namespace iERP.Web.Areas.ISO.Controllers
{
    [BaseSystem(Name = "Bối cảnh tổ chức", Icon = "FolderHome", IsActive = true, IsShow = true, IsGroup = true, Position =7)]
    [SystemAuthorize(CheckAuthorize = false)]
    public class DepartmentContextController : BaseController
    {
        public const string Code = "DepartmentContext";
    }
}
