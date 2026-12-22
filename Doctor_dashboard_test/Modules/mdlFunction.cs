namespace Doctor_dashboard_test.Modules
{
    public static class mdlFunction
    {
        public static string Cleanse(string sInput)
        {
            return sInput.Trim().Replace("'", "''");
        }
    }
}
