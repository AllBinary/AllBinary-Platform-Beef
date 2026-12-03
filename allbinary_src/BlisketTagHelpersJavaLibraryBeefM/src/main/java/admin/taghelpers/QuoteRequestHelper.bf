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

    public class QuoteRequestHelper : ModifyTable
    {
        public LogUtil logUtil;
        public WeblisketSession weblisketSession;
        public StoreFrontInterface storeFrontInterface;
        public QuoteRequest quoteRequest;

        public void jfields_QuoteRequestHelper()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_QuoteRequestHelper();
        HttpServletRequest request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        this.weblisketSession = new WeblisketSession(hashMap, pageContext);
        this.quoteRequest = new QuoteRequest(this.weblisketSession.getUserName(), request);
        String storeName = ((String)(Object)(hashMap.get(StoreFrontData.getInstance().NAME)));
        if (storeName != null)
        {
            this.storeFrontInterface = StoreFrontFactory.getInstance(storeName);
        }
        }
    

        public virtual Object isValid()
        {
        return this.quoteRequest.isValid();
        }
    

        public virtual String validationInfo()
        {
        return this.quoteRequest.validationInfo();
        }
    

        public override String insert()
        {
        {
            BasicArrayList values = this.quoteRequest.toVector();
            QuoteRequestEntityFactory.getInstance().getQuoteRequestEntityInstance().insert(values);
            String success = "New QuoteRequest Successfully added to the QuoteRequest Table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "add()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to add QuoteRequest";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "add()", e);
            }
            return error;
        }
        }
    

        public override String update()
        {
        {
            HashMap values = this.quoteRequest.toHashMap();
            QuoteRequestEntityFactory.getInstance().getQuoteRequestEntityInstance().update(this.quoteRequest.getUserName(), values);
            String success = "New QuoteRequest Successfully updated";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "update()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to update QuoteRequest";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error;
        }
        }
    

        public override String delete_()
        {
        return this.commonStrings.NOT_IMPLEMENTED;
        }
    }
}

