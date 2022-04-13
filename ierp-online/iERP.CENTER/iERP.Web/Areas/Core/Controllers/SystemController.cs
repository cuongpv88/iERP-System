using iERP.Core;
using iERP.Services;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace iERP.Web.Areas.Core.Controllers
{
    public class SystemController : BaseController
    {
        SystemSV systemSV = new SystemSV();
        public ActionResult UpdateToCenter()
        {
            bool success = true;
            try
            {
                systemSV.UpdateSystem(true);
            }
            catch {
                success = false;
            }
            return Json(success, JsonRequestBehavior.AllowGet);
        }
    }
}
