using System;
using System.Data.SqlClient;
using System.Configuration;

namespace LMS_ProjectTraining
{
    public class dbcon
    {
        static SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["LibraryDB"].ConnectionString);

        public static SqlConnection GetCon()
        {
            return con;
        }

        public static void OpenCon()
        {
            if (con.State == System.Data.ConnectionState.Closed)
                con.Open();
        }

        public static void CloseCon()
        {
            if (con.State == System.Data.ConnectionState.Open)
                con.Close();
        }
    }
}