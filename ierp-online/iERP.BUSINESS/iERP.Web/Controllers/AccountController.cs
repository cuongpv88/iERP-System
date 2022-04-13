using System;
using System.Linq;
using System.Web.Mvc;
using Ext.Net;
using Ext.Net.MVC;
using iERP.Core;
using iERP.Items;
using iERP.Services;
using iERP.Utilities;

namespace iERP.Web.Controllers
{
    /// <summary>
    /// 
    /// </summary>
    [AllowAnonymous]
    public class AccountController : BaseController
    {
        /// <summary>
        /// 
        /// </summary>
        /// <param name="prefix"></param>
        /// <param name="effect"></param>
        /// <returns></returns>
        public ActionResult Captcha(string prefix, bool effect = true)
        {
            Captcha security = new Captcha();
            return security.CreateCaptcha(prefix, effect);
        }
        /// <summary>
        /// 
        /// </summary>
        /// <param name="languague"></param>
        /// <returns></returns>
        public ActionResult ChangeLanguague(string languague)
        {
            BaseCulture.SetCultureOfUserPrincipal(languague);
            X.Redirect(SystemAuthenticate.LoginUrl);

            return this.Direct();
        }
        /// <summary>
        /// 
        /// </summary>
        /// <param name="customerId"></param>
        /// <param name="iErpCode"></param>
        /// <returns></returns>
        public ActionResult SaveMail(int customerId = 0, string iErpCode = "")
        {
            var t = Request.Params.AllKeys.Where(a => a.Contains("uId")).Select(a => System.Convert.ToInt32(Request.Params[a])).ToArray();
            if (t != null)
            {
                CustomerSurveyResultSV customerSv = new CustomerSurveyResultSV();
                customerSv.SaveAnswerSurvey(t, customerId, iErpCode);
                return PartialView("Success");
            }
            else
            {
                return PartialView("Error");
            }
        }
        /// <summary>
        /// 
        /// </summary>
        /// <param name="customerId"></param>
        /// <param name="iErpCode"></param>
        /// <param name="auditId"></param>
        /// <returns></returns>
        public ActionResult SaveAuditMail(int customerId = 0, string iErpCode = "", int auditId = 0)
        {
            if (auditId != 0 && customerId != 0 && !string.IsNullOrEmpty(iErpCode))
            {
                try
                {
                    var result = Request.Params.AllKeys.Where(p => p.Contains("uId"))
                                             .Select(p => new CustomerAssessResultItem { CriteriaID = int.Parse(p.ToString().Substring(4), 0), Point = int.Parse(Request.Params[p]) })
                                             .ToList();
                    var CustomerAuditResultService = new CustomerAssessResultSV();
                    CustomerAuditResultService.SaveMailAudit(result, auditId, customerId);
                    return PartialView("Success");
                }
                catch
                {

                }

            }
            return PartialView("Error");
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        public ActionResult Config()
        {
            return View();
        }
        /// <summary>
        /// 
        /// </summary>
        /// <param name="database"></param>
        /// <returns></returns>
        [HttpPost]
        public ActionResult Config(iERP.Core.Database database = null)
        {
            try
            {
                //if (ModelState.IsValid && BaseDatabase.CheckDatabaseExist(database))
                if (!ModelState.IsValid)
                {
                    BaseConfig.SetDatabaseCenter(database);
                    var systemSV = new CenterSystemSV();
                    systemSV.RegisterSystem();
                    X.Redirect("~/Account/Login");
                }
                else {
                    Ultility.ShowMessageBox(message: "Database Not Exist!!!", icon: MessageBox.Icon.WARNING);
                }
            }
            catch(Exception ex){
                throw ex;
            }
            return this.Direct();
        }
        
        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        public ActionResult Login()
        {
            //BaseSystem system = new BaseSystem();
            //var systemSV = new CenterSystemSV();
            //systemSV.UpdateSystem();
            //var modules = system.GetAutoModules<BusinessModuleItem>();

            //var funtions = system.GetAutoFunctions<BusinessFunctionItem>(modules);

            //var actions = system.GetAutoActions<BusinessActionItem>(funtions);

            //ViewBag.Modules = modules;
            //ViewBag.Funtions = modules;
            //ViewBag.Modules = modules;

            ViewBag.Languagues = getLanguagues();
            return View();
        }

        /// <summary>
        /// 
        /// </summary>
        /// <param name="user"></param>
        /// <returns></returns>
        [HttpPost]
        public ActionResult Login(BusinessUserLoginItem user)
        {
            // CuongPV. Add errorCode for logging in.
            Ultility.SetErrorCodeLogin("0");
            // End.

            if (ModelState.IsValid)
            {
                var error = SystemAuthenticate.Login(user);
                if (error == ELogin.Success)
                {
                    X.Redirect(SystemAuthenticate.LoginSuccessUrl);
                }
                else
                {
                    // CuongPV. Add errorCode for logging in.
                    if (Ultility.GetErrorCodeLogin() == "NotActive")
                    {
                        // Account is not activated
                        string message = getMessageError(error);
                        Ultility.CreateMessageBox(RequestMessage.Notify, message, MessageBox.Icon.WARNING);
                    }
                    else if (Ultility.GetErrorCodeLogin() == "errorPassword")
                    {
                        // Password is not correct
                        Ultility.CreateMessageBox(RequestMessage.Notify, "Mật khẩu không đúng!", MessageBox.Icon.WARNING);
                    }
                    // End.
                }
            }

            return this.FormPanel(this.ModelState);
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        public ActionResult Register()
        {
            return View();
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        public ActionResult Logout()
        {
            SystemAuthenticate.Logout();
            return Redirect(SystemAuthenticate.LoginUrl);
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        public ActionResult AccessDenied()
        {
            Ultility.CreateMessageBox(RequestMessage.Notify, "Bạn không có quyền truy cập chức năng này !", MessageBox.Icon.WARNING);
            return this.Direct(false);
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        private SelectList getLanguagues()
        {
            var languagueDefault = BaseCulture.GetCultureOfUserPrincipal(User);
            var languagues = new SelectList(BaseCulture.GetCultures(), "CultureCode", "CultureName", languagueDefault);

            return languagues;
        }

        /// <summary>
        /// 
        /// </summary>
        /// <param name="error"></param>
        /// <returns></returns>
        private string getMessageError(ELogin error)
        {
            string message = string.Empty;
            switch (error)
            {
                case ELogin.NotSupportCookie: message = RequestMessage.CookiesNotSupport; break;
                case ELogin.ErrorInfo: message = RequestMessage.LoginInfoIncorrect; break;
                case ELogin.NotActivated: message = RequestMessage.LoginNotActivated; break;
                case ELogin.ErrorCode: message = RequestMessage.LoginCodeIncorrect; break;
                case ELogin.Success: message = RequestMessage.LoginSuccess; break;
                case ELogin.Fail: message = RequestMessage.LoginFail; break;
            }
            return message;
        }
    }
}
