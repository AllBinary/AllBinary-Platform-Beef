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

    public class GeneratorStoreFrontContextView : HttpStoreComponentView
    {
        public LogUtil logUtil;

        public void jfields_GeneratorStoreFrontContextView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_GeneratorStoreFrontContextView();
        
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("View Name: ", JR.str(transformInfoInterface.getName())), this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public virtual String view(String group)
        {
        String result = TransformsGeneratorUtil.getInstance().generateComponentsFromObjectConfig(this.abeClientInformation, this.getTransformInfoInterface(), group);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPEXTRAOUTPUT))
        {
            return result;
        }
        else
        {
            return StringUtil.getInstance().EMPTY_STRING;
        }
        }
    

        public override String view()
        {
        {
            return this.view(TransformInfosData.getInstance().ALL);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

