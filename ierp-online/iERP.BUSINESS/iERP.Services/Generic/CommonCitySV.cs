using iERP.DA.Generic;
using iERP.Items;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace iERP.Services
{
    public class CommonCitySV
    {
        private CommonCityDA cityDA = new CommonCityDA();

        public List<ComboboxItem> getCombobox(string code)
        {
            List<ComboboxItem> lst = cityDA.GetQuery(i => i.CountryCode == code).Select(item => new ComboboxItem
            {
                ID = item.ID,
                Name = item.Name
            }).ToList();
            return lst;
        }
    }
}
