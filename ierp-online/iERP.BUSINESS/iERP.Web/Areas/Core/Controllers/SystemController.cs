using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using iERP.Core;
using iERP.Services;

namespace iERP.Web.Areas.Core.Controllers
{
    public class SystemController : BaseController
    {
        public ActionResult Setup(int customerID)
        {
            bool success = true;
            try
            {
                BusinessSystemSV systemSV = new BusinessSystemSV();
                success = systemSV.SetupSystem(customerID);
            }
            catch
            {
                success = false;
            }
            return Json(success, JsonRequestBehavior.AllowGet);
        }
        /// <summary>
        /// 
        /// </summary>
        /// <param name="customerID"></param>
        /// <returns></returns>
        public ActionResult Update(int customerID)
        {
            bool success = true;
            try
            {
                BusinessSystemSV systemSV = new BusinessSystemSV();
                success = systemSV.UpdateSystem(customerID);
            }
            catch
            {
                success = false;
            }
            return Json(success, JsonRequestBehavior.AllowGet);
        }
        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        public ActionResult UpdateToCenter()
        {
            bool success = true;
            try
            {
                CenterSystemSV systemSV = new CenterSystemSV();
                systemSV.UpdateSystem();
            }
            catch
            {
                success = false;
            }
            return Json(success, JsonRequestBehavior.AllowGet);
        }
    }
}
