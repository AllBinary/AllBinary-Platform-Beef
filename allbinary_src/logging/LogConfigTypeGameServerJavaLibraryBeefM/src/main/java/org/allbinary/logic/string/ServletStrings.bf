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

    public class ServletStrings
    {
        public String DOPOST;
        public String DOGET;
        public String REQUEST_EXCEPTION;
        public static ServletStrings instance;

        static this()
        {
            ServletStrings.instance = new ServletStrings();
        }

        public this()
        {
            this.jfields_ServletStrings();
        }

        public void jfields_ServletStrings()
        {
            this.DOPOST = "doPost";
            this.DOGET = "doGet";
            this.REQUEST_EXCEPTION = "Request Failed";
        }
    

        public static ServletStrings getInstance()
        {
        return ServletStrings.instance;
        }
    }
}

