using System;
using System.Collections.Generic;
using iERP.Core;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using Ext.Net;
using Ext.Net.MVC;
using iERP.Items;
namespace iERP.Web.Areas.Stock.Controllers
{
    [BaseSystem(Name = "Bảng kê đóng gói", Icon = "FolderPageWhite", IsActive = true, IsShow = true, Parent = AddinController.Code, IsGroup = true, Position = 4)]
    [SystemAuthorize(CheckAuthorize = false)]
    public class BuildController : BaseController
    {
        //
        // GET: /Stock/Build/
        public const string Code = "Build";    
    }
}
