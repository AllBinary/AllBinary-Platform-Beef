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

    public class Properties
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public HashMap propertiesHashMap;

        public void jfields_Properties()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_Properties();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
        {
            this.logUtil.putF("Start/Tag", this, this.commonStrings.CONSTRUCTOR);
        }
        this.propertiesHashMap = StdUtil.getInstance().createHashMap();
        }
    

        public virtual HashMap getPropertiesHashMap()
        {
        return this.propertiesHashMap;
        }
    

        public virtual int32 doEndTag()
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
        {
            this.logUtil.putF("Tag Ended", this, "doEndTag");
        }
        this.propertiesHashMap = StdUtil.getInstance().createHashMap();
        return TagSupport.EVAL_PAGE;
        }
    }
}

