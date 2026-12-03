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

    public class TransformTemplateFactory
    {
        public LogUtil logUtil;
        public static TransformTemplateFactory instance;

        static this()
        {
            TransformTemplateFactory.instance = new TransformTemplateFactory();
        }

        public void jfields_TransformTemplateFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static TransformTemplateFactory getInstance()
        {
        return TransformTemplateFactory.instance;
        }
    

        public this()
        {
            this.jfields_TransformTemplateFactory();
        }
    

        public virtual TransformTemplateInterface getInstance(AbeClientInformationInterface abeClientInformation, String templateName, HashMap propertiesHashMap, PageContext pageContext)
        {
        {
            TransformInfoEntity transformInfoEntity = TransformInfoEntityBuilder.getInstance();
            TransformInfoInterface transformInfoInterface = transformInfoEntity.get(templateName, propertiesHashMap, pageContext);
            return ((TransformTemplateInterface)(Object)(TransformInfoObjectFactory.getInstance().getInstance(abeClientInformation, transformInfoInterface)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed To Get Instance";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                this.logUtil.put(JR.cat(JR.cat(JR.str(error), JR.str(templateName)), "->TemplateFactory"), this, "getInstance(viewName, HashMap, PageContext)", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

