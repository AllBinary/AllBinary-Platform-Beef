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

    public class DbWorkFlowFactory
    {
        public LogUtil logUtil;
        public static DbWorkFlowFactory instance;

        static this()
        {
            DbWorkFlowFactory.instance = new DbWorkFlowFactory();
        }

        public void jfields_DbWorkFlowFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static DbWorkFlowFactory getInstance()
        {
        return DbWorkFlowFactory.instance;
        }
    

        public this()
        {
            this.jfields_DbWorkFlowFactory();
        }
    

        public virtual WorkFlowInterface getInstance(AbeClientInformationInterface abeClientInformation, HashMap hashMap)
        {
        {
            String className = ((String)(Object)(hashMap.get(DynamicObjectData.NAME)));
            Object[] params_ = new Object[1];
            String[] classes = new String[1];
            classes[0] = JR.getClass(hashMap);
            params_[0] = ((Object)(hashMap));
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
    }
}

