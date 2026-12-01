// Generated Code Do Not Modify
namespace AllBinary
{

    public class SqlTypeStrings
    {
        public String CHAR_COLUMN;
        public String INT_COLUMN;
        public String MAX_SIZE;
        public String SIXTY_SIZE;
        public String NOT_NULL;
        public String ONE_SIZE;
        public String TWO_SIZE;
        public String THREE_SIZE;
        public String SIX_SIZE;
        public String ELEVEN_SIZE;
        public String TWELVE_SIZE;
        public String ONE_KB_CHAR_COLUMN;
        public String MAX_CHAR_COLUMN;
        public String MAX_CHAR_COLUMN_NOT_NULL;
        public String SIXTY_CHAR_COLUMN_NOT_NULL;
        public String ONE_CHAR_COLUMN_NOT_NULL;
        public String SIX_CHAR_COLUMN_NOT_NULL;
        public String TWELVE_CHAR_COLUMN_NOT_NULL;
        public String TWO_INT_NOT_NULL;
        public String THREE_INT_NOT_NULL;
        public String FOUR_INT_NOT_NULL;
        public String MAX_INT_NOT_NULL;
        public String MAX_INT_UNSIGNED;
        public String MAX_INT_UNSIGNED_NOT_NULL;
        public String MAX_BIG_INT_NOT_NULL;
        public String MAX_BIG_INT_UNSIGNED;
        public String MAX_BIG_INT_UNSIGNED_NOT_NULL;
        public String MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL;
        public String LONG_BLOB;
        public String BLOB;
        public String BLOB_NOT_NULL;
        public static SqlTypeStrings instance;

        static this()
        {
            SqlTypeStrings.instance = new SqlTypeStrings();
        }

        public this()
        {
            this.jfields_SqlTypeStrings();
        }

        public void jfields_SqlTypeStrings()
        {
            this.CHAR_COLUMN = "VARCHAR";
            this.INT_COLUMN = "VARCHAR";
            this.MAX_SIZE = "(255)";
            this.SIXTY_SIZE = "(60)";
            this.NOT_NULL = "NOT NULL";
            this.ONE_SIZE = "(1)";
            this.TWO_SIZE = "(2)";
            this.THREE_SIZE = "(3)";
            this.SIX_SIZE = "(6)";
            this.ELEVEN_SIZE = "(11)";
            this.TWELVE_SIZE = "(12)";
            this.ONE_KB_CHAR_COLUMN = JR.toString(new StringMaker().append_(CommonSeps.getInstance().SPACE).append_(this.CHAR_COLUMN).append_("(1024)").append_(CommonSeps.getInstance().COMMA_SEP));
            this.MAX_CHAR_COLUMN = JR.toString(new StringMaker().append_(CommonSeps.getInstance().SPACE).append_(this.CHAR_COLUMN).append_(this.MAX_SIZE).append_(CommonSeps.getInstance().COMMA_SEP));
            this.MAX_CHAR_COLUMN_NOT_NULL = JR.toString(new StringMaker().append_(CommonSeps.getInstance().SPACE).append_(this.CHAR_COLUMN).append_(this.MAX_SIZE).append_(CommonSeps.getInstance().SPACE).append_(this.NOT_NULL).append_(CommonSeps.getInstance().COMMA_SEP));
            this.SIXTY_CHAR_COLUMN_NOT_NULL = JR.toString(new StringMaker().append_(CommonSeps.getInstance().SPACE).append_(this.CHAR_COLUMN).append_(this.SIXTY_SIZE).append_(this.NOT_NULL).append_(CommonSeps.getInstance().COMMA_SEP));
            this.ONE_CHAR_COLUMN_NOT_NULL = JR.toString(new StringMaker().append_(CommonSeps.getInstance().SPACE).append_(this.CHAR_COLUMN).append_(this.ONE_SIZE).append_(this.NOT_NULL).append_(CommonSeps.getInstance().COMMA_SEP));
            this.SIX_CHAR_COLUMN_NOT_NULL = JR.toString(new StringMaker().append_(CommonSeps.getInstance().SPACE).append_(this.CHAR_COLUMN).append_(this.SIX_SIZE).append_(this.NOT_NULL).append_(CommonSeps.getInstance().COMMA_SEP));
            this.TWELVE_CHAR_COLUMN_NOT_NULL = JR.toString(new StringMaker().append_(CommonSeps.getInstance().SPACE).append_(this.CHAR_COLUMN).append_(this.TWELVE_SIZE).append_(this.NOT_NULL).append_(CommonSeps.getInstance().COMMA_SEP));
            this.TWO_INT_NOT_NULL = " INT(2) NOT NULL, ";
            this.THREE_INT_NOT_NULL = " INT(3) NOT NULL, ";
            this.FOUR_INT_NOT_NULL = " INT(4) NOT NULL, ";
            this.MAX_INT_NOT_NULL = " INT(11) NOT NULL, ";
            this.MAX_INT_UNSIGNED = " INT(11) UNSIGNED, ";
            this.MAX_INT_UNSIGNED_NOT_NULL = " INT(11) UNSIGNED NOT NULL, ";
            this.MAX_BIG_INT_NOT_NULL = " BIGINT(19) NOT NULL, ";
            this.MAX_BIG_INT_UNSIGNED = " BIGINT(19) UNSIGNED, ";
            this.MAX_BIG_INT_UNSIGNED_NOT_NULL = " BIGINT(19) UNSIGNED NOT NULL, ";
            this.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL = " BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,";
            this.LONG_BLOB = " LONGBLOB, ";
            this.BLOB = " BLOB, ";
            this.BLOB_NOT_NULL = " BLOB NOT NULL, ";
        }
    

        public static SqlTypeStrings getInstance()
        {
        return SqlTypeStrings.instance;
        }
    }
}

