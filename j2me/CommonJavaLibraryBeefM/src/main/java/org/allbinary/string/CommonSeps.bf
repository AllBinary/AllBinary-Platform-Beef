// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2011 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot 
//   
namespace AllBinary
{

    public class CommonSeps
    {
        public String NEW_LINE;
        public String SEMICOLON;
        public String EQUALS;
        public String SPACE;
        public String COMMA;
        public String COLON;
        public String PERIOD;
        public String UNDERSCORE;
        public String COLON_SEP;
        public String COMMA_SEP;
        public String PARENTHESIS_OPEN;
        public String PARENTHESIS_CLOSE;
        public String BRACE_OPEN;
        public String BRACE_CLOSE;
        public String BRACKET_OPEN;
        public String BRACKET_CLOSE;
        public String DASH;
        public String PERCENT;
        public String AMPERSAND;
        public String FORWARD_SLASH;
        public String BACK_SLASH;
        public String QUESTION;
        public String QUOTE;
        public String QUOTE_END;
        public String COMMENT;
        public String INDENT;
        public static CommonSeps instance;

        static this()
        {
            CommonSeps.instance = new CommonSeps();
        }

        public this()
        {
            this.jfields_CommonSeps();
        }

        public void jfields_CommonSeps()
        {
            this.NEW_LINE = "\n";
            this.SEMICOLON = ";";
            this.EQUALS = "=";
            this.SPACE = " ";
            this.COMMA = ",";
            this.COLON = ":";
            this.PERIOD = ".";
            this.UNDERSCORE = "_";
            this.COLON_SEP = JR.toString(new StringMaker().append_(this.COLON).append_(this.SPACE));
            this.COMMA_SEP = JR.toString(new StringMaker().append_(this.COMMA).append_(this.SPACE));
            this.PARENTHESIS_OPEN = "(";
            this.PARENTHESIS_CLOSE = ")";
            this.BRACE_OPEN = "{";
            this.BRACE_CLOSE = "}";
            this.BRACKET_OPEN = "[";
            this.BRACKET_CLOSE = "]";
            this.DASH = "-";
            this.PERCENT = "%";
            this.AMPERSAND = "&";
            this.FORWARD_SLASH = "/";
            this.BACK_SLASH = "\\";
            this.QUESTION = "?";
            this.QUOTE = "\"";
            this.QUOTE_END = "\",";
            this.COMMENT = "//";
            this.INDENT = "    ";
        }
    

        public static CommonSeps getInstance()
        {
        return CommonSeps.instance;
        }
    }
}

