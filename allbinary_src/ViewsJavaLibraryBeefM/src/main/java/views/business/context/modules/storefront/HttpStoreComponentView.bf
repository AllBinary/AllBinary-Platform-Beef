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

    public class HttpStoreComponentView : HttpComponentView
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;

        public void jfields_HttpStoreComponentView()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_HttpStoreComponentView();
        
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("View Name: ", JR.str(transformInfoInterface.getName())), this, this.commonStrings.CONSTRUCTOR);
        }
        this.setTransformDocumentInterface(TransformStoreDocumentFactory.getInstance(this.getPageContext(), this.getWeblisketSession()));
        }
    

        public override String view()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(this.commonStrings.START, this, "view");
            }
            this.toXmlDoc();
            String success = XmlDocumentHelper.toString(this.getDoc());
            String result = new StoreTransformer(this.abeClientInformation, this.getTransformInfoInterface()).translate(success);
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

