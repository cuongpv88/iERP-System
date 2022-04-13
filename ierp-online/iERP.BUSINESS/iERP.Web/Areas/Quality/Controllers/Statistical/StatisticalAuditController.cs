using iERP.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using Ext.Net;
using Ext.Net.MVC;
using iERP.Services;
using iERP.Utilities;
using iERP.Items;

namespace iERP.Web.Areas.Quality.Controllers
{
    [BaseSystem(Name = "Đánh giá", Icon = "ChartPie", IsActive = true, IsShow = false, Position = 3, Parent = GroupStatisticalController.Code)]
    [SystemAuthorize(CheckAuthorize = false)]
    public class StatisticalAuditController : BaseController
    {
    }
}
