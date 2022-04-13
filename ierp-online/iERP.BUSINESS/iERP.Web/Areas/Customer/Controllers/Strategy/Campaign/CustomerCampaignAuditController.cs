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
    public class CustomerCampaignAuditController : BaseController
    {
        private CustomerCampaignAuditSV customerAuditService = new CustomerCampaignAuditSV();

        public ActionResult LoadAudits(StoreRequestParameters parameters, int campaignId = 0)
        {
           // int total;
           //var lstData = customerAuditService.GetAll(parameters.Page, parameters.Limit, out total, campaignId);
           // return this.Store(lstData, total);
            return View();
        }
        public ActionResult Insert(AuditItem audit, int campaignId = 0)
        {
            var success = false;
            try
            {
               customerAuditService.Insert(audit, campaignId);
                success = true;
            }
            catch (Exception ex)
            {
                Ultility.CreateNotification(message: RequestMessage.CreateError, error: true);
                throw;
            }
            return this.FormPanel(success);
        }
    }
}
