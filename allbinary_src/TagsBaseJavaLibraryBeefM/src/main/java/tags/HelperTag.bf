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

    public class HelperTag : PropertiesTag
    {
        public LogUtil logUtil;
        public TagHelperFactoryInterface tagHelperFactoryInterface;
        public Object anyType;

        public void jfields_HelperTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TagHelperFactoryInterface tagHelperFactoryInterface)
        {
            this.jfields_HelperTag();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        this.tagHelperFactoryInterface = tagHelperFactoryInterface;
        }
    

        public virtual void setHelper()
        {
        if (this.anyType == null)
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
            {
                this.logUtil.putF(JR.cat("Creating TagHelper with: \n", JR.str(JR.toString(this.getPropertiesHashMap()))), this, "doStartTag");
            }
            this.anyType = this.tagHelperFactoryInterface.getInstance(this.getPropertiesHashMap(), this.pageContext);
        }
        }
    

        public virtual Object getHelper()
        {
        return this.anyType;
        }
    

        public override int32 doEndTag()
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
        {
            this.logUtil.putF("Tag Ended", this, "doEndTag");
        }
        this.anyType = null;
        return base.doEndTag();
        }
    }
}

