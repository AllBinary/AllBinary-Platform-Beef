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

    public class TagWorkFlowFactory
    {
        public LogUtil logUtil;
        public static TagWorkFlowFactory instance;

        static this()
        {
            TagWorkFlowFactory.instance = new TagWorkFlowFactory();
        }

        public void jfields_TagWorkFlowFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static TagWorkFlowFactory getInstance()
        {
        return TagWorkFlowFactory.instance;
        }
    

        public this()
        {
            this.jfields_TagWorkFlowFactory();
        }
    

        public virtual WorkFlowInterface getInstance(AbeClientInformationInterface abeClientInformation, HashMap propertiesHashMap, PageContext pageContext)
        {
        {
            String workFlowClassName = ((String)(Object)(propertiesHashMap.get(DynamicObjectData.NAME)));
            Object[] params_ = new Object[2];
            String[] classes = new String[2];
            classes[0] = JR.getClass(propertiesHashMap);
            classes[1] = AbeFactory.getInstance().getClass(abeClientInformation, "javax.servlet.jsp.PageContext");
            params_[0] = ((Object)(propertiesHashMap));
            params_[1] = ((Object)(pageContext));
            return ((WorkFlowInterface)(Object)(AbeFactory.getInstance().getInstance(abeClientInformation, workFlowClassName, classes, params_)));
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                String workFlowClassName = ((String)(Object)(propertiesHashMap.get(DynamicObjectData.NAME)));
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Failed To Get Instance: ");
                stringBuffer.append_(workFlowClassName);
                stringBuffer.append_("->");
                stringBuffer.append_(JR.getClass(TagWorkFlowFactory.instance));
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(JR.toString(stringBuffer), this, commonStrings.GET_INSTANCE, e);
            }
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                String workFlowClassName = ((String)(Object)(propertiesHashMap.get(DynamicObjectData.NAME)));
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Failed To Get Instance: ");
                stringBuffer.append_(workFlowClassName);
                stringBuffer.append_("->");
                stringBuffer.append_(JR.getClass(TagWorkFlowFactory.instance));
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(JR.toString(stringBuffer), this, commonStrings.GET_INSTANCE, e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

