using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace iERP.Core
{
	[AttributeUsage(AttributeTargets.All, AllowMultiple = false)]
	public class ReportAttribute : Attribute
	{
		public ReportAttribute(ReportType type, string name = "")
		{
			this.Type = type;
			this.Name = name;
		}

		public ReportType Type { get; set; }

		public string Name { get; set; }
	}
}
