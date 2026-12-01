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

    public class HelperFactory
    {
        public LogUtil logUtil;

        public void jfields_HelperFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_HelperFactory();
        }
    

        public static Object getInstance(AbeClientInformationInterface abeClientInformation, String factoryName, String className, HashMap hashMap, HttpServletRequest httpServletRequest)
        {
        LogUtil logUtil = LogUtil.getInstance();
        {
            Object[] params_ = new Object[2];
            String[] classes = new String[2];
            AbeFactory abeFactory = AbeFactory.getInstance();
            classes[0] = JR.getClass(hashMap);
            classes[1] = abeFactory.getClass(abeClientInformation, "javax.servlet.http.HttpServletRequest");
            params_[0] = ((Object)(hashMap));
            params_[1] = ((Object)(httpServletRequest));
            Object anyType = abeFactory.getInstance(abeClientInformation, className, classes, params_);
            return anyType;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            String error = JR.cat(JR.cat(JR.cat("Failed To Get Instance Args: HashMap=", JR.str(JR.toString(hashMap))), " HttpServletRequest="), JR.str(httpServletRequest));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                logUtil.put(error, JR.cat(JR.str(factoryName), "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e);
            }
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed To Get Instance";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                logUtil.put(error, JR.cat(JR.str(factoryName), "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e);
            }
            return null;
        }
        }
    

        public static Object getInstance(AbeClientInformationInterface abeClientInformation, String factoryName, String className, HashMap hashMap, PageContext pageContext)
        {
        LogUtil logUtil = LogUtil.getInstance();
        {
            Object[] params_ = new Object[2];
            String[] classes = new String[2];
            AbeFactory abeFactory = AbeFactory.getInstance();
            classes[0] = JR.getClass(hashMap);
            classes[1] = abeFactory.getClass(abeClientInformation, "javax.servlet.jsp.PageContext");
            params_[0] = ((Object)(hashMap));
            params_[1] = ((Object)(pageContext));
            Object anyType = abeFactory.getInstance(abeClientInformation, className, classes, params_);
            return anyType;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                String error = JR.cat(JR.cat(JR.cat("Failed To Get Instance Args: HashMap=", JR.str(JR.toString(hashMap))), " PageContext="), JR.str(pageContext));
                logUtil.put(error, JR.cat(JR.str(factoryName), "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e);
            }
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, JR.cat(JR.str(factoryName), "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e);
            }
            return null;
        }
        }
    

        public static Object getInstance(AbeClientInformationInterface abeClientInformation, String factoryName, String className, HashMap hashMap, HashMap specialhashMap, PageContext pageContext)
        {
        LogUtil logUtil = LogUtil.getInstance();
        {
            Object[] params_ = new Object[3];
            String[] classes = new String[3];
            AbeFactory abeFactory = AbeFactory.getInstance();
            classes[0] = JR.getClass(hashMap);
            classes[1] = JR.getClass(specialhashMap);
            classes[2] = abeFactory.getClass(abeClientInformation, "javax.servlet.jsp.PageContext");
            params_[0] = ((Object)(hashMap));
            params_[1] = ((Object)(specialhashMap));
            params_[2] = ((Object)(pageContext));
            Object anyType = abeFactory.getInstance(abeClientInformation, className, classes, params_);
            return anyType;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                String error = JR.cat(JR.cat(JR.cat("Failed To Get Instance Args: HashMap=", JR.str(JR.toString(hashMap))), " PageContext="), JR.str(pageContext));
                logUtil.put(error, JR.cat(JR.str(factoryName), "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e);
            }
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, JR.cat(JR.str(factoryName), "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e);
            }
            return null;
        }
        }
    

        public static Object getInstance(AbeClientInformationInterface abeClientInformation, String factoryName, String className)
        {
        LogUtil logUtil = LogUtil.getInstance();
        {
            Object anyType = AbeFactory.getInstance().getInstance(abeClientInformation, className);
            return anyType;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, JR.cat(JR.str(factoryName), "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e);
            }
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, JR.cat(JR.str(factoryName), "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e);
            }
            return null;
        }
        }
    }
}

