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

    public class StoreTagWorkFlowFactory
    {
        public LogUtil logUtil;
        public static StoreTagWorkFlowFactory instance;

        static this()
        {
            StoreTagWorkFlowFactory.instance = new StoreTagWorkFlowFactory();
        }

        public void jfields_StoreTagWorkFlowFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static StoreTagWorkFlowFactory getInstance()
        {
        return StoreTagWorkFlowFactory.instance;
        }
    

        public this()
        {
            this.jfields_StoreTagWorkFlowFactory();
        }
    

        public virtual StoreWorkFlowInterface getInstance(AbeClientInformationInterface abeClientInformation, HashMap propertiesHashMap, PageContext pageContext)
        {
        {
            String workFlowClassName = ((String)(Object)(propertiesHashMap.get(DynamicObjectData.NAME)));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Creating WorkFlow: ");
                stringBuffer.append_(workFlowClassName);
                stringBuffer.append_("->");
                stringBuffer.append_(JR.getClass(StoreTagWorkFlowFactory.instance));
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.putF(JR.toString(stringBuffer), this, commonStrings.GET_INSTANCE);
            }
            Object[] params_ = new Object[2];
            String[] classes = new String[2];
            classes[0] = JR.getClass(propertiesHashMap);
            classes[1] = AbeFactory.getInstance().getClass(abeClientInformation, "javax.servlet.jsp.PageContext");
            params_[0] = ((Object)(propertiesHashMap));
            params_[1] = ((Object)(pageContext));
            return ((StoreWorkFlowInterface)(Object)(AbeFactory.getInstance().getInstance(abeClientInformation, workFlowClassName, classes, params_)));
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                String workFlowClassName = ((String)(Object)(propertiesHashMap.get(DynamicObjectData.NAME)));
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Error Creating WorkFlow: ");
                stringBuffer.append_(workFlowClassName);
                stringBuffer.append_("->");
                stringBuffer.append_(JR.getClass(StoreTagWorkFlowFactory.instance));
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
                stringBuffer.append_("Error Creating WorkFlow: ");
                stringBuffer.append_(workFlowClassName);
                stringBuffer.append_("->");
                stringBuffer.append_(JR.getClass(StoreTagWorkFlowFactory.instance));
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(JR.toString(stringBuffer), this, commonStrings.GET_INSTANCE, e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

