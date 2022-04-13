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
    [BaseSystem(Name = "Quản lý tin tức", IsActive = true, IsShow = true, IsGroup = true, Position = 4, Icon = "PageWhite")]
    public class GroupNewsController : BaseController
    {
        public const string Code = "GroupNews";
    }
}