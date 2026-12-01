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

    public class StoreValidationTransformTag : ValidationTransformTag
    {
        public LogUtil logUtil;
        public String storeName;

        public void jfields_StoreValidationTransformTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this() : base()
        {
            this.jfields_StoreValidationTransformTag();
        
        }
    

        public override void setStoreName(String value)
        {
        this.storeName = value;
        this.getPropertiesHashMap().put(StoreFrontData.getInstance().NAME, this.storeName);
        }
    

        public override int32 doStartTag()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
            {
                this.logUtil.putF("Tag Start", this, this.tagStrings.DO_START_TAG);
            }
            return base.doStartTag();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return StoreValidationTransformTag.SKIP_BODY;
        }
        }
    }
}

