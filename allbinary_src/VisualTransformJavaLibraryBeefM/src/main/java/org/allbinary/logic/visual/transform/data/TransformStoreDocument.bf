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

    public class TransformStoreDocument : TransformHttpRequestDocument
    {
        public LogUtil logUtil;

        public void jfields_TransformStoreDocument()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(PageContext pageContext, WeblisketSession weblisketSession) : base(pageContext, weblisketSession)
        {
            this.jfields_TransformStoreDocument();
        
        {
            String storeName = weblisketSession.getStoreName();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("Using Session StoreName: ", JR.str(storeName)), this, this.commonStrings.CONSTRUCTOR);
            }
            this.getBaseNode().appendChild(StoreFrontViewFactory.getInstance(storeName).toXmlNode(this.getDoc()));
            this.getBaseNode().appendChild(new RequestParams(((HttpServletRequest)(Object)(pageContext.getRequest()))).toXmlNode(this.getDoc()));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            { JR.Throw(e); return; }
        }
        }
    

        public this(SearchRequest searchRequest) : base(searchRequest)
        {
            this.jfields_TransformStoreDocument();
        
        {
            this.getBaseNode().appendChild(StoreFrontViewFactory.getInstance(searchRequest.getStoreFront().getName()).toXmlNode(this.getDoc()));
            this.getBaseNode().appendChild(searchRequest.getParams().getParamsNode(this.getDoc()));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            { JR.Throw(e); return; }
        }
        }
    }
}

