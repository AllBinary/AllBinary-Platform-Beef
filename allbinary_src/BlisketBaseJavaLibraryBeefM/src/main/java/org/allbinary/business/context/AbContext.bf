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

    public class AbContext
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public HashMap propertiesHashMap;
        public PageContext pageContext;

        public void jfields_AbContext()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(HashMap propertiesHashMap, PageContext pageContext)
        {
            this.jfields_AbContext();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Properties HashMap: ", JR.str(JR.toString(propertiesHashMap))), this, this.commonStrings.CONSTRUCTOR);
        }
        this.propertiesHashMap = propertiesHashMap;
        this.pageContext = pageContext;
        }
    

        public virtual WeblisketSessionInterface getWeblisketSession()
        {
        return new WeblisketSession(this.propertiesHashMap, this.pageContext);
        }
    

        public virtual PageContext getPageContext()
        {
        return this.pageContext;
        }
    

        public virtual HashMap getPropertiesHashMap()
        {
        return this.propertiesHashMap;
        }
    }
}

