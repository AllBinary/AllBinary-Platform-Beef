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

    public class InputOutputTypeData
    {
        public String NAME;
        public String FILE;
        public String RESPONSE;
        public String DB;
        public String JSP;
        public String JSP_FRAGMENT;
        public String PHP;
        public String ASP;
        public String PL;
        public String DEFAULT;
        public String DEFAULT_FRAGMENT;
        public static InputOutputTypeData instance;

        static this()
        {
            InputOutputTypeData.instance = new InputOutputTypeData();
        }

        public void jfields_InputOutputTypeData()
        {
            this.NAME = "INPUT_OUTPUT_TYPE_NAME";
            this.FILE = "INPUT_OUTPUT_TYPE_FILE";
            this.RESPONSE = "INPUT_OUTPUT_TYPE_RESPONSE";
            this.DB = "INPUT_OUTPUT_TYPE_DB";
            this.JSP = "jsp";
            this.JSP_FRAGMENT = "jspf";
            this.PHP = "php";
            this.ASP = "asp";
            this.PL = "pl";
            this.DEFAULT = this.JSP;
            this.DEFAULT_FRAGMENT = this.JSP_FRAGMENT;
        }
    

        public static InputOutputTypeData getInstance()
        {
        return InputOutputTypeData.instance;
        }
    

        public this()
        {
            this.jfields_InputOutputTypeData();
        }
    }
}

