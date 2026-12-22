using Doctor_dashboard_test.Modules;
using Newtonsoft.Json.Linq;
using System;
using System.Collections.Generic;
using System.Data;
using System.Net.Http;
using System.Threading.Tasks;
using System.Web.Http;
using static Doctor_dashboard_test.Modules.mdlFunction;

namespace Doctor_dashboard_test.Controllers
{
    public class DoctorsDashboardAdminController : ApiController
    {
        public async Task<JObject> Post([FromBody] JObject value)
        {
            string branch = Cleanse((string)value["branch"] ?? "");
            string date_filter = Cleanse((string)value["date_filter"] ?? "");

            MdlDBObject2 dbObjectInstance = new MdlDBObject2();

            List<string> queries = new List<string>();

            if (date_filter == "today")
            {
                queries.Add($" scheduled_at >= '{DateTime.Now:yyyy-MM-dd} 00:00:00' AND scheduled_at <= '{DateTime.Now:yyyy-MM-dd} 23:59:59'");
            }
            else if (date_filter == "week")
            {
                int diff = (7 + (DateTime.Now.DayOfWeek - DayOfWeek.Monday)) % 7;
                DateTime weekStart = DateTime.Now.AddDays(-diff).Date;
                DateTime weekEnd = weekStart.AddDays(6);

                queries.Add($" scheduled_at >= '{weekStart:yyyy-MM-dd} 00:00:00' AND scheduled_at <= '{weekEnd:yyyy-MM-dd} 23:59:59'");
            }
            else if (date_filter == "month")
            {
                queries.Add($" MONTH(scheduled_at) = {DateTime.Now.Month}");
            }

            if (!string.IsNullOrEmpty(branch))
            {
                queries.Add($" a.branch = '{branch}'");
            }

            string where_query = $"";

            if (queries.Count > 0)
            {
                where_query = "WHERE " + string.Join(" AND ", queries);
            }

            string select_kpis = $@"
            SELECT
                COUNT(id)                                                AS total_appointments,
                SUM(status = 'completed')                               AS total_completed,
                ROUND((SUM(status = 'completed') / COUNT(id)) * 100, 2) AS completion_rate,
                SUM(status = 'no_show')                                 AS total_no_show,
                ROUND((SUM(status = 'no_show') / COUNT(id)) * 100, 2)  AS no_show_rate,
                COUNT(DISTINCT doctor_id)                               AS active_doctors
            FROM appointments a {where_query};";
            DataTable dt_kpis;

            try
            {
                DataSet ds_kpis = dbObjectInstance.GetDataSet(select_kpis);
                dt_kpis = ds_kpis.Tables[0];
            }
            catch (Exception ex)
            {
                // Handle the exception (e.g., log it, return an error response, etc.)
                throw new HttpResponseException(Request.CreateErrorResponse(
                    System.Net.HttpStatusCode.InternalServerError,
                    "Error: Cannot get kpis"
                ));
            }

            var kpis = new JObject
            {
                ["total_appointments"] = Convert.ToInt32(dt_kpis.Rows[0]["total_appointments"] ?? 0),
                ["total_completed"] = Convert.ToInt32(dt_kpis.Rows[0]["total_completed"] == DBNull.Value ? 0 : dt_kpis.Rows[0]["total_completed"]),
                ["completion_rate"] = Convert.ToDecimal(dt_kpis.Rows[0]["completion_rate"] == DBNull.Value ? 0 : dt_kpis.Rows[0]["completion_rate"]),
                ["total_no_show"] = Convert.ToInt32(dt_kpis.Rows[0]["total_no_show"] == DBNull.Value ? 0 : dt_kpis.Rows[0]["total_no_show"]),
                ["no_show_rate"] = Convert.ToDecimal(dt_kpis.Rows[0]["no_show_rate"] == DBNull.Value ? 0 : dt_kpis.Rows[0]["no_show_rate"]),
                ["active_doctors"] = Convert.ToInt32(dt_kpis.Rows[0]["active_doctors"] ?? 0)
            };

            string select_status_breakdown = $"SELECT SUM(status = 'completed') AS total_completed, SUM(status = 'pending') AS total_pending, SUM(status = 'cancelled') AS total_cancelled, SUM(status = 'no_show') AS total_no_show FROM appointments a {where_query};";
            DataTable dt_status_breakdown;

            try
            {
                DataSet ds_status_breakdown = dbObjectInstance.GetDataSet(select_status_breakdown);
                dt_status_breakdown = ds_status_breakdown.Tables[0];
            }
            catch
            {
                throw new HttpResponseException(Request.CreateErrorResponse(
                System.Net.HttpStatusCode.InternalServerError,
                "Error: Cannot get status breakdown"));
            }

            var status_breakdown = new JObject
            {
                ["total_completed"] = Convert.ToInt32(dt_status_breakdown.Rows[0]["total_completed"] == DBNull.Value ? 0 : dt_status_breakdown.Rows[0]["total_completed"]),
                ["total_pending"] = Convert.ToInt32(dt_status_breakdown.Rows[0]["total_pending"] == DBNull.Value ? 0 : dt_status_breakdown.Rows[0]["total_pending"]),
                ["total_cancelled"] = Convert.ToInt32(dt_status_breakdown.Rows[0]["total_cancelled"] == DBNull.Value ? 0 : dt_status_breakdown.Rows[0]["total_cancelled"]),
                ["total_no_show"] = Convert.ToInt32(dt_status_breakdown.Rows[0]["total_no_show"] == DBNull.Value ? 0 : dt_status_breakdown.Rows[0]["total_no_show"])
            };

            string select_doctor_utilization = $@"SELECT a.doctor_id, d.name, COUNT(a.id) AS filled_slots FROM appointments a LEFT JOIN doctors d ON d.id = a.doctor_id {where_query} GROUP BY a.doctor_id;";
            DataTable dt_doctor_utilization;

            try
            {
                DataSet ds_doctor_utilization = dbObjectInstance.GetDataSet(select_doctor_utilization);
                dt_doctor_utilization = ds_doctor_utilization.Tables[0];
            }
            catch (Exception ex)
            {
                throw new HttpResponseException(Request.CreateErrorResponse(
                    System.Net.HttpStatusCode.InternalServerError,
                    $"Error: Cannot get doctor utilization {ex}"
                ));
            }

            JArray doctor_utilization = new JArray();
            foreach (DataRow row in dt_doctor_utilization.Rows)
            {
                decimal total = Convert.ToDecimal(dt_kpis.Rows[0]["total_appointments"]);
                decimal filled = Convert.ToDecimal(row["filled_slots"]);

                doctor_utilization.Add(new JObject
                {
                    ["doctor_id"] = Convert.ToInt32(row["doctor_id"]),
                    ["name"] = row["name"].ToString(),
                    ["total_slots"] = Convert.ToInt32(dt_kpis.Rows[0]["total_appointments"]),
                    ["filled_slots"] = Convert.ToInt32(row["filled_slots"]),
                    ["utilization_pct"] = total > 0 ? Math.Round((filled / total) * 100, 2) : 0
                });
            }

            string select_latest_appointment = $"SELECT a.id AS appointment_id, a.patient_name, d.name, d.specialty, a.scheduled_at, a.status FROM appointments a LEFT JOIN doctors d ON d.id = a.doctor_id {where_query} ORDER BY a.scheduled_at DESC LIMIT 10;";
            DataTable dt_latest_appointment;

            try
            {
                DataSet ds_latest_appointment = dbObjectInstance.GetDataSet(select_latest_appointment);
                dt_latest_appointment = ds_latest_appointment.Tables[0];
            }
            catch (Exception ex)
            {
                throw new HttpResponseException(Request.CreateErrorResponse(
                    System.Net.HttpStatusCode.InternalServerError,
                    $"Error: Cannot get latest appointments {ex}"
                ));
            }

            var latest_appointment = new JArray();
            foreach(DataRow row in dt_latest_appointment.Rows)
            {
                latest_appointment.Add(new JObject
                {
                    ["appointment_id"] = Convert.ToInt32(row["appointment_id"]),
                    ["patient_name"] = row["patient_name"].ToString(),
                    ["doctor_name"] = row["name"].ToString(),
                    ["specialty"] = row["specialty"].ToString(),
                    ["scheduled_at"] = Convert.ToDateTime(row["scheduled_at"]).ToString("yyyy-MM-dd HH:mm:ss"),
                    ["status"] = row["status"].ToString()
                });
            }

            return new JObject
            {
                ["kpis"] = kpis,
                ["status_breakdown"] = status_breakdown,
                ["doctor_utilization"] = doctor_utilization,
                ["latest_appointments"] = latest_appointment
            };
        }
    }
}