using MySql.Data.MySqlClient;
using System.Data;
using static mdlVarConst;

namespace Doctor_dashboard_test.Modules
{
    public class MdlDBObject2
    {
        private readonly MySqlConnection myConnection = new MySqlConnection();

        private bool Connect()
        {
            try
            {
                myConnection.ConnectionString = connection_string.Trim();
                myConnection.Open();
                return true;
            }
            catch (MySqlException)
            {
                return false;
            }
        }

        public DataSet GetDataSet(string strQuery)
        {
            if (!Connect()) return null;
            try
            {
                MySqlDataAdapter myDataAdapter = new MySqlDataAdapter(strQuery, myConnection);
                DataSet myDataSet = new DataSet();
                myDataAdapter.Fill(myDataSet);
                myDataAdapter.Dispose();
                return myDataSet;
            }
            catch (MySqlException)
            {
                return null;
            }
            finally
            {
                myConnection.Close();
            }
        }
    }
}
