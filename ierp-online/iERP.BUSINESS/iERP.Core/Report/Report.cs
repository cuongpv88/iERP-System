using System;
using System.Collections.Generic;
using System.Linq;
using System.Reflection;
using System.Runtime.InteropServices;
using Microsoft.Office.Interop.Word;

namespace iERP.Core
{
	public class Report
	{
		public void Export(object data, ReportInfo info)
		{
			Application application = (Application)Activator.CreateInstance(Marshal.GetTypeFromCLSID(new Guid("000209FF-0000-0000-C000-000000000046")));
			application.Visible = false;
			try
			{
				Documents documents = application.Documents;
				object obj = info.PathOpen;
				object obj2 = Missing.Value;
				object obj3 = Missing.Value;
				object value = Missing.Value;
				object value2 = Missing.Value;
				object value3 = Missing.Value;
				object value4 = Missing.Value;
				object value5 = Missing.Value;
				object value6 = Missing.Value;
				object value7 = Missing.Value;
				object value8 = Missing.Value;
				object value9 = Missing.Value;
				object value10 = Missing.Value;
				object value11 = Missing.Value;
				object value12 = Missing.Value;
				object value13 = Missing.Value;
				Document document = documents.Open(ref obj, ref obj2, ref obj3, ref value, ref value2, ref value3, ref value4, ref value5, ref value6, ref value7, ref value8, ref value9, ref value10, ref value11, ref value12, ref value13);
				foreach (TableReport tableReport in info.Tables)
				{
					IEnumerable<object> enumerable = (IEnumerable<object>)data.GetType().GetProperty(tableReport.Code).GetValue(data);
					if (enumerable != null && enumerable.Count<object>() != 0)
					{
						Bookmarks bookmarks = document.Bookmarks;
						obj = tableReport.Index;
						Bookmark bookmark = bookmarks[ref obj];
						Table table = bookmark.Range.Tables[1];
						int num = 2;
						if (table.Rows.Count == 1)
						{
							Rows rows = table.Rows;
							obj = Missing.Value;
							rows.Add(ref obj);
						}
						foreach (object obj4 in enumerable)
						{
							table.AllowAutoFit = false;
							if (table.Rows.Count > num)
							{
								Rows rows2 = table.Rows;
								obj = table.Rows[num];
								rows2.Add(ref obj);
							}
							else
							{
								Rows rows3 = table.Rows;
								obj = Missing.Value;
								rows3.Add(ref obj);
							}
							foreach (FieldReport fieldReport in tableReport.Columns)
							{
								try
								{
									Cell cell = table.Cell(num, fieldReport.Index);
									PropertyInfo property = obj4.GetType().GetProperty(fieldReport.Code);
									object value14 = property.GetValue(obj4);
									Type propertyType = property.PropertyType;
									if (value14 != null)
									{
										if (propertyType == typeof(bool))
										{
											int num2 = Convert.ToBoolean(value14) ? 254 : 168;
											Range range = cell.Range;
											Range range2 = range;
											obj = WdUnits.wdCharacter;
											obj2 = -1;
											range2.MoveEnd(ref obj, ref obj2);
											range.Select();
											Selection selection = application.Selection;
											int characterNumber = num2;
											obj = "Wingdings";
											obj2 = true;
											obj3 = WdFontBias.wdFontBiasDontCare;
											selection.InsertSymbol(characterNumber, ref obj, ref obj2, ref obj3);
										}
										else
										{
											cell.Range.Text = ((value14 != null) ? value14.ToString() : string.Empty);
										}
									}
								}
								catch
								{
								}
							}
							num++;
						}
						if (table.Rows.Count >= num)
						{
							table.Rows[num].Delete();
						}
					}
				}
				foreach (FieldReport fieldReport2 in info.Fields)
				{
					Find find = application.Selection.Find;
					object obj5 = data.GetType().GetProperty(fieldReport2.Code).GetValue(data);
					if (obj5 == null)
					{
						obj5 = string.Empty;
					}
					string text = (fieldReport2.ValueMap.IndexOf("[") > 0) ? fieldReport2.ValueMap : ("[" + fieldReport2.ValueMap + "]");
					find.Format = false;
					find.Text = text;
					find.Replacement.Text = obj5.ToString();
					object obj6 = WdReplace.wdReplaceAll;
					Find find2 = find;
					obj = obj6;
					obj2 = Missing.Value;
					obj3 = Missing.Value;
					value = Missing.Value;
					value2 = Missing.Value;
					value3 = Missing.Value;
					value4 = Missing.Value;
					value5 = Missing.Value;
					value6 = Missing.Value;
					value7 = Missing.Value;
					value8 = Missing.Value;
					value9 = Missing.Value;
					value10 = Missing.Value;
					value11 = Missing.Value;
					value12 = Missing.Value;
					find2.Execute(ref obj2, ref obj3, ref value, ref value2, ref value3, ref value4, ref value5, ref value6, ref value7, ref value8, ref obj, ref value9, ref value10, ref value11, ref value12);
				}
				WdSaveFormat wdSaveFormat = WdSaveFormat.wdFormatDocumentDefault;
				string text2 = info.PathSave.Split(new char[]
				{
					'.'
				}).LastOrDefault<string>();
				string text3 = text2.ToLower();
				if (text3 != null)
				{
					if (!(text3 == "doc"))
					{
						if (!(text3 == "pdf"))
						{
							if (!(text3 == "docx"))
							{
								if (text3 == "xml")
								{
									wdSaveFormat = WdSaveFormat.wdFormatXML;
								}
							}
							else
							{
								wdSaveFormat = WdSaveFormat.wdFormatDocument;
							}
						}
						else
						{
							wdSaveFormat = WdSaveFormat.wdFormatPDF;
						}
					}
					else
					{
						wdSaveFormat = WdSaveFormat.wdFormatDocument;
					}
				}
				_Document document2 = document;
				obj = info.PathSave;
				obj2 = wdSaveFormat;
				obj3 = Missing.Value;
				value = Missing.Value;
				value2 = Missing.Value;
				value3 = Missing.Value;
				value4 = Missing.Value;
				value5 = Missing.Value;
				value6 = Missing.Value;
				value7 = Missing.Value;
				value8 = Missing.Value;
				value9 = Missing.Value;
				value10 = Missing.Value;
				value11 = Missing.Value;
				value12 = Missing.Value;
				value13 = Missing.Value;
				object value15 = Missing.Value;
				document2.SaveAs2(ref obj, ref obj2, ref obj3, ref value, ref value2, ref value3, ref value4, ref value5, ref value6, ref value7, ref value8, ref value9, ref value10, ref value11, ref value12, ref value13, ref value15);
			}
			catch (Exception ex)
			{
				throw ex;
			}
			finally
			{
				_Application application2 = application;
				object obj = false;
				object obj2 = Missing.Value;
				object obj3 = Missing.Value;
				application2.Quit(ref obj, ref obj2, ref obj3);
			}
		}

		public void DocumentToPDF(string pathOpen, string pathSave)
		{
			Application application = (Application)Activator.CreateInstance(Marshal.GetTypeFromCLSID(new Guid("000209FF-0000-0000-C000-000000000046")));
			application.Visible = false;
			Documents documents = application.Documents;
			object obj = pathOpen;
			object obj2 = Missing.Value;
			object value = Missing.Value;
			object value2 = Missing.Value;
			object value3 = Missing.Value;
			object value4 = Missing.Value;
			object value5 = Missing.Value;
			object value6 = Missing.Value;
			object value7 = Missing.Value;
			object value8 = Missing.Value;
			object value9 = Missing.Value;
			object value10 = Missing.Value;
			object value11 = Missing.Value;
			object value12 = Missing.Value;
			object value13 = Missing.Value;
			object value14 = Missing.Value;
			Document document = documents.Open(ref obj, ref obj2, ref value, ref value2, ref value3, ref value4, ref value5, ref value6, ref value7, ref value8, ref value9, ref value10, ref value11, ref value12, ref value13, ref value14);
			WdSaveFormat wdSaveFormat = WdSaveFormat.wdFormatPDF;
			_Document document2 = document;
			obj = pathSave;
			obj2 = wdSaveFormat;
			value = Missing.Value;
			value2 = Missing.Value;
			value3 = Missing.Value;
			value4 = Missing.Value;
			value5 = Missing.Value;
			value6 = Missing.Value;
			value7 = Missing.Value;
			value8 = Missing.Value;
			value9 = Missing.Value;
			value10 = Missing.Value;
			value11 = Missing.Value;
			value12 = Missing.Value;
			value13 = Missing.Value;
			value14 = Missing.Value;
			object value15 = Missing.Value;
			document2.SaveAs2(ref obj, ref obj2, ref value, ref value2, ref value3, ref value4, ref value5, ref value6, ref value7, ref value8, ref value9, ref value10, ref value11, ref value12, ref value13, ref value14, ref value15);
			_Application application2 = application;
			obj = false;
			obj2 = Missing.Value;
			value = Missing.Value;
			application2.Quit(ref obj, ref obj2, ref value);
		}

		public ReportBase GetTemplate(Type type)
		{
			ReportBase reportBase = new ReportBase();
			IEnumerable<MemberInfo> reportMembers = this.getReportMembers(type);
			foreach (MemberInfo memberInfo in reportMembers)
			{
				PropertyInfo propertyInfo = (PropertyInfo)memberInfo;
				ReportAttribute reportAttribute = this.getReportAttribute(propertyInfo);
				if (reportAttribute.Type == ReportType.Table)
				{
					TableReport tableReport = new TableReport();
					tableReport.Code = propertyInfo.Name;
					tableReport.Name = (string.IsNullOrEmpty(reportAttribute.Name) ? propertyInfo.Name : reportAttribute.Name);
					Type type2 = propertyInfo.PropertyType.GenericTypeArguments[0];
					IEnumerable<MemberInfo> reportMembers2 = this.getReportMembers(type2);
					foreach (MemberInfo memberInfo2 in reportMembers2)
					{
						ReportAttribute reportAttribute2 = this.getReportAttribute(memberInfo2);
						if (reportAttribute2.Type == ReportType.Column)
						{
							FieldReport item = new FieldReport
							{
								Code = memberInfo2.Name,
								Name = (string.IsNullOrEmpty(reportAttribute2.Name) ? memberInfo2.Name : reportAttribute2.Name)
							};
							tableReport.Columns.Add(item);
						}
					}
					reportBase.Tables.Add(tableReport);
				}
				if (reportAttribute.Type == ReportType.Field)
				{
					FieldReport fieldReport = new FieldReport();
					fieldReport.Code = propertyInfo.Name;
					fieldReport.Name = (string.IsNullOrEmpty(reportAttribute.Name) ? propertyInfo.Name : reportAttribute.Name);
					reportBase.Fields.Add(fieldReport);
				}
			}
			return reportBase;
		}

		public ReportBase GetTemplate(string path)
		{
			ReportBase reportBase = new ReportBase();
			Application application = (Application)Activator.CreateInstance(Marshal.GetTypeFromCLSID(new Guid("000209FF-0000-0000-C000-000000000046")));
			application.Visible = false;
			Documents documents = application.Documents;
			object obj = path;
			object value = Missing.Value;
			object value2 = Missing.Value;
			object value3 = Missing.Value;
			object value4 = Missing.Value;
			object value5 = Missing.Value;
			object value6 = Missing.Value;
			object value7 = Missing.Value;
			object value8 = Missing.Value;
			object value9 = Missing.Value;
			object value10 = Missing.Value;
			object value11 = Missing.Value;
			object value12 = Missing.Value;
			object value13 = Missing.Value;
			object value14 = Missing.Value;
			object value15 = Missing.Value;
			Document document = documents.Open(ref obj, ref value, ref value2, ref value3, ref value4, ref value5, ref value6, ref value7, ref value8, ref value9, ref value10, ref value11, ref value12, ref value13, ref value14, ref value15);
			int num = 0;
			foreach (object obj2 in document.Bookmarks)
			{
				Bookmark bookmark = (Bookmark)obj2;
				foreach (object obj3 in bookmark.Range.Tables)
				{
					Table table = (Table)obj3;
					num++;
					TableReport tableReport = new TableReport
					{
						Code = bookmark.Name,
						Name = bookmark.Name,
						Index = num,
						ValueMap = num + "." + bookmark.Name
					};
					for (int k = 1; k <= table.Columns.Count; k++)
					{
						FieldReport item = new FieldReport
						{
							Code = table.Cell(1, k).Range.Text.Trim(new char[]
							{
								'\a',
								'\r',
								'f',
								'\n',
								'\t'
							}),
							Name = table.Cell(1, k).Range.Text.Trim(new char[]
							{
								'\a',
								'\r',
								'f',
								'\n',
								'\t'
							}),
							Index = k,
							ValueMap = k + "." + table.Cell(1, k).Range.Text.Trim(new char[]
							{
								'\a',
								'\r',
								'f',
								'\n',
								'\t'
							})
						};
						tableReport.Columns.Add(item);
					}
					reportBase.Tables.Add(tableReport);
				}
			}
			List<string> list = (from i in document.Content.Text.Trim().Split(new char[]
			{
				'\a',
				'\r',
				'f',
				'\n',
				'\t'
			})
								 where i.Contains("[") && i.Contains("]")
								 select i).ToList<string>();
			int num2 = 0;
			foreach (string text in list)
			{
				string[] array = text.Split(new char[]
				{
					'['
				});
				foreach (string text2 in array)
				{
					int num3 = text2.IndexOf(']');
					if (num3 > 0)
					{
						num2++;
						string text3 = text2.Remove(num3);
						FieldReport item2 = new FieldReport
						{
							Code = text3,
							Name = text3,
							Index = num2,
							ValueMap = num2 + "." + text3
						};
						reportBase.Fields.Add(item2);
					}
				}
			}
			_Application application2 = application;
			obj = Missing.Value;
			value = Missing.Value;
			value2 = Missing.Value;
			application2.Quit(ref obj, ref value, ref value2);
			return reportBase;
		}

		private IEnumerable<MemberInfo> getReportMembers(Type type)
		{
			return from m in type.GetMembers()
				   where Attribute.IsDefined(m, typeof(ReportAttribute))
				   select m;
		}

		private ReportAttribute getReportAttribute(MemberInfo item)
		{
			return item.GetCustomAttributes(typeof(ReportAttribute), false).Cast<ReportAttribute>().FirstOrDefault<ReportAttribute>();
		}
	}
}
