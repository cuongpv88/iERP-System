using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using iERP.Items;
using iERP.Items.Position;

namespace iERP.Web.Areas.Position.Models
{
    public class PositiomRespModel
    {
        public int page { get; set; }
        public int pageSize { get; set; }
        public int total { get; set; }
        public List<PositionItem> lstPosition { get; set; }
        public PositionItem position { get; set; }
    }
}