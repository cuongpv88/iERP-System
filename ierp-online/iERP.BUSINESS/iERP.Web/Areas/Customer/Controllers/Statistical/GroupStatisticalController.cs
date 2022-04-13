using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using iERP.Core;
using iERP.Services;
using Ext.Net;
using Ext.Net.MVC;
using iERP.Web;
using iERP.Items;
using System.IO;
using iERP.Utilities;
namespace iERP.Web.Areas.Customer.Controllers
{
    [BaseSystem(Name = "Thống kê", Icon = "ChartBar", IsActive = true, IsShow = true, Position = 9, IsGroup = true)]
    public class GroupStatisticalController : BaseController
    {
        public const string Code = "GroupStatistical";
    }
}
