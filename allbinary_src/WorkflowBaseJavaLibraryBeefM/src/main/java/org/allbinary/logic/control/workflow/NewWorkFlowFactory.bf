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

    public class NewWorkFlowFactory
    {
        public LogUtil logUtil;
        public static NewWorkFlowFactory instance;

        static this()
        {
            NewWorkFlowFactory.instance = new NewWorkFlowFactory();
        }

        public void jfields_NewWorkFlowFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static NewWorkFlowFactory getInstance()
        {
        return NewWorkFlowFactory.instance;
        }
    

        public this()
        {
            this.jfields_NewWorkFlowFactory();
        }
    

        public virtual WorkFlowInterface getInstance(AbeClientInformationInterface abeClientInformation, HashMap hashMap, PageContext pageContext)
        {
        {
            String className = ((String)(Object)(hashMap.get(DynamicObjectData.NAME)));
            Object[] params_ = new Object[2];
            String[] classes = new String[2];
            classes[0] = JR.getClass(hashMap);
            classes[1] = AbeFactory.getInstance().getClass(abeClientInformation, "javax.servlet.jsp.PageContext");
            params_[0] = ((Object)(hashMap));
            params_[1] = ((Object)(pageContext));
            Object anyType = AbeFactory.getInstance().getInstance(abeClientInformation, className, classes, params_);
            return ((WorkFlowInterface)(Object)(new WorkFlowWrapper(anyType)));
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, "getInstance(HashMap)", e);
            }
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, "getInstance(HashMap)", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual WorkFlowInterface getInstance(AbeClientInformationInterface abeClientInformation, String className)
        {
        {
            StringUtil stringUtil = StringUtil.getInstance();
            if ((className != null) && (JString.compareTo(className, stringUtil.EMPTY_STRING) != 0))
            {
                Object anyType = AbeFactory.getInstance().getInstance(abeClientInformation, className, null, null);
                return ((WorkFlowInterface)(Object)(new WorkFlowWrapper(anyType)));
            }
            else
            {
                { JR.Throw(new JException("No WorkFlow ClassName")); return default; }
            }
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

