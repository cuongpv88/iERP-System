using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace iERP.Core
{
	public class ReportBase
	{
		public ReportBase()
		{
			this.Tables = new List<TableReport>();
			this.Fields = new List<FieldReport>();
		}

		public List<TableReport> Tables { get; set; }

		public List<FieldReport> Fields { get; set; }
	}
}
