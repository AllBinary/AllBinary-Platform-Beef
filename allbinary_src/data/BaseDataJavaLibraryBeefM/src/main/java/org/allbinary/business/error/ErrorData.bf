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

    public class ErrorData
    {
        public String NAME;
        public String TEXT;
        public static ErrorData instance;

        static this()
        {
            ErrorData.instance = new ErrorData();
        }

        public void jfields_ErrorData()
        {
            this.NAME = "ERROR_NAME";
            this.TEXT = "ERROR_TEXT";
        }
    

        public static ErrorData getInstance()
        {
        return ErrorData.instance;
        }
    

        public this()
        {
            this.jfields_ErrorData();
        }
    }
}

