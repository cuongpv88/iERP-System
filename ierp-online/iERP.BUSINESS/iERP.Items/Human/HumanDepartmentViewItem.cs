using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace iERP.Items
{
    public class HumanDepartmentViewItem
    {
        public int ID { get; set; }
        public string Name { get; set; }
        public List<int> IDs { get; set; }
        public string strIDs
        {
            get
            {
                if (IDs != null)
                {
                    return iERP.Utilities.Convert.ToString(IDs);
                }
                else {
                    return ID.ToString();
                }
            }
            set
            {
                IDs = iERP.Utilities.Convert.ToListInt(value);
                ID = IDs.Count > 0 ? IDs[0] : 0;
            }
        }
    }
}
