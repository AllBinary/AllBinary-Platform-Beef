// Generated Code Do Not Modify
namespace AllBinary
{

    public class SqlStrings
    {
        public String CREATE_DATABASE;
        public String DROP_TABLE;
        public String CREATE_TABLE;
        public String START;
        public String SELECT;
        public String FROM;
        public String SELECT_ALL;
        public String WHERE;
        public String AND;
        public String UPDATE;
        public String SET;
        public String SELECT_ALL_FROM;
        public String DELETE;
        public String LIKE_QUOTE;
        public String INSERT_INTO;
        public String VALUES;
        public String ORDER_BY;
        public String COUNT;
        public String ASC;
        public String DESC;
        public String PRIMARY_KEY;
        public String END;
        public String EQUAL_QUOTE;
        public String CLOSE_QUOTE;
        public String EQUAL_QUOTE_NO_SPACE;
        public String ESCAPE;
        public String DOUBLE_ESCAPE;
        public String MORE_THAN_QUOTE;
        public String LESS_THAN_QUOTE;
        public String SINGLE_QUOTE_COMMA_SEP;
        public String ID;
        public String SQL_STATEMENT_LABEL;
        public String COLUMN_VALUE;
        public String CREATE_RETURN;
        public String FIELD_VALUE;
        public static SqlStrings instance;

        static this()
        {
            SqlStrings.instance = new SqlStrings();
        }

        public this()
        {
            this.jfields_SqlStrings();
        }

        public void jfields_SqlStrings()
        {
            this.CREATE_DATABASE = "CREATE DATABASE ";
            this.DROP_TABLE = "DROP TABLE ";
            this.CREATE_TABLE = "CREATE TABLE ";
            this.START = " (";
            this.SELECT = "SELECT ";
            this.FROM = " FROM ";
            this.SELECT_ALL = "SELECT *";
            this.WHERE = " WHERE ";
            this.AND = " AND ";
            this.UPDATE = "UPDATE ";
            this.SET = " SET ";
            this.SELECT_ALL_FROM = JR.cat(JR.str(this.SELECT_ALL), JR.str(this.FROM));
            this.DELETE = "DELETE";
            this.LIKE_QUOTE = " LIKE \"";
            this.INSERT_INTO = "INSERT INTO ";
            this.VALUES = " VALUES ('";
            this.ORDER_BY = "ORDER BY";
            this.COUNT = "COUNT(";
            this.ASC = "ASC";
            this.DESC = "DESC";
            this.PRIMARY_KEY = "PRIMARY KEY(";
            this.END = ") )";
            this.EQUAL_QUOTE = " = \"";
            this.CLOSE_QUOTE = CommonSeps.getInstance().QUOTE;
            this.EQUAL_QUOTE_NO_SPACE = "=\"";
            this.ESCAPE = "\\";
            this.DOUBLE_ESCAPE = "\\\\";
            this.MORE_THAN_QUOTE = " > \"";
            this.LESS_THAN_QUOTE = " < \"";
            this.SINGLE_QUOTE_COMMA_SEP = "','";
            this.ID = "ID";
            this.SQL_STATEMENT_LABEL = "SQL Statement: ";
            this.COLUMN_VALUE = "\nColumn Value: ";
            this.CREATE_RETURN = " Created Successfully";
            this.FIELD_VALUE = "\nField Value: ";
        }
    

        public static SqlStrings getInstance()
        {
        return SqlStrings.instance;
        }
    }
}

