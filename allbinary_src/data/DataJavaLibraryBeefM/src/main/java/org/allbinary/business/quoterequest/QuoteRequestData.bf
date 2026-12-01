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

    public class QuoteRequestData
    {
        public String ID;
        public String PROJECT_INFO;
        public String CUSTOMER_COMMENTS;
        public String BUDGET;
        public String TIMEFRAME;
        public String COMMENTS;
        public static QuoteRequestData instance;

        static this()
        {
            QuoteRequestData.instance = new QuoteRequestData();
        }

        public void jfields_QuoteRequestData()
        {
            this.ID = "QUOTEREQUEST_ID";
            this.PROJECT_INFO = "QUOTEREQUEST_PROJECT_INFO";
            this.CUSTOMER_COMMENTS = "QUOTEREQUEST_CUSTOMER_COMMENTS";
            this.BUDGET = "QUOTEREQUEST_BUDGET";
            this.TIMEFRAME = "QUOTEREQUEST_TIMEFRAME";
            this.COMMENTS = "QUOTEREQUEST_COMMENTS";
        }
    

        public static QuoteRequestData getInstance()
        {
        return QuoteRequestData.instance;
        }
    

        public this()
        {
            this.jfields_QuoteRequestData();
        }
    }
}

