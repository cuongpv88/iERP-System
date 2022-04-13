using Ext.Net;
using Ext.Net.MVC;
using iERP.Base;
using iERP.Core;
using iERP.DA;
using iERP.Items;
using iERP.Services;
using iERP.Utilities;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
namespace iERP.Web.Areas.Web.Controllers
{
    [BaseSystem(Name = "Quản lý thư viện", IsActive = true, IsShow = true, IsGroup = true, Position = 5, Icon = "FolderUser")]
    public class GroupLibraryController : BaseController
    {
        public const string Code = "GroupLibrary";
    }
}