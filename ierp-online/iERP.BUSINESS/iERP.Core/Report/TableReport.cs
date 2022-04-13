using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace iERP.Core
{
	public class TableReport : FieldReport
	{
		public TableReport()
		{
			this.Columns = new List<FieldReport>();
		}

		public List<FieldReport> Columns { get; set; }
	}
}
