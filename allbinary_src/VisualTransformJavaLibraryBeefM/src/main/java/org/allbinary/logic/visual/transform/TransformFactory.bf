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

    public class TransformFactory
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public static TransformFactory instance;

        static this()
        {
            TransformFactory.instance = new TransformFactory();
        }

        public void jfields_TransformFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public static TransformFactory getInstance()
        {
        return TransformFactory.instance;
        }
    

        public this()
        {
            this.jfields_TransformFactory();
        }
    

        public virtual TransformInterface getInstance(AbeClientInformationInterface abeClientInformation, String viewName, TransformInfoInterface ownerTransformInfoInterface)
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY))
            {
                this.logUtil.putF(JR.cat("Creating Transform: ", JR.str(viewName)), this, this.commonStrings.GET_INSTANCE);
            }
            TransformInfoHttpInterface ownerTransformInfoHttpInterface = ((TransformInfoHttpInterface)(Object)(ownerTransformInfoInterface));
            TransformInfoEntity transformInfoEntity = TransformInfoEntityBuilder.getInstance();
            TransformInfoInterface transformInfoInterface = transformInfoEntity.get(viewName, ownerTransformInfoHttpInterface.getPropertiesHashMap(), ownerTransformInfoHttpInterface.getPageContext());
            if (transformInfoInterface == null)
            {
                { JR.Throw(new JException(JR.cat("No Such View In DB: ", JR.str(viewName)))); return default; }
            }
            transformInfoInterface.setChild();
            Object anyType = TransformInfoObjectFactory.getInstance().getInstance(abeClientInformation, transformInfoInterface);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY))
            {
                this.logUtil.putF(JR.cat("Created Transform: ", JR.str(viewName)), this, this.commonStrings.GET_INSTANCE);
            }
            return ((TransformInterface)(Object)(anyType));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual TransformInterface getInstance(AbeClientInformationInterface abeClientInformation, HashMap propertiesHashMap, PageContext pageContext)
        {
        {
            TransformInfoData transformInfoData = TransformInfoData.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY))
            {
                this.logUtil.putF(JR.cat("Creating Transform: ", JR.str(propertiesHashMap.get(transformInfoData.NAME))), this, this.commonStrings.GET_INSTANCE);
            }
            TransformInfoEntity transformInfoEntity = TransformInfoEntityBuilder.getInstance();
            TransformInfoInterface transformInfoInterface = transformInfoEntity.get(((String)(Object)(propertiesHashMap.get(transformInfoData.NAME))), propertiesHashMap, pageContext);
            if (transformInfoInterface != null)
            {
                transformInfoInterface.override_(propertiesHashMap);
            }
            else
            {
                transformInfoInterface = ((TransformInfoInterface)(Object)(TransformInfoHttpFactory.getInstance(propertiesHashMap, pageContext)));
            }
            Object anyType = TransformInfoObjectFactory.getInstance().getInstance(abeClientInformation, transformInfoInterface);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY))
            {
                this.logUtil.putF(JR.cat("Created Transform: ", JR.str(propertiesHashMap.get(transformInfoData.NAME))), this, this.commonStrings.GET_INSTANCE);
            }
            return ((TransformInterface)(Object)(anyType));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Failed To Get Instance: ");
                stringBuffer.append_(((String)(Object)(propertiesHashMap.get(TransformInfoData.getInstance().NAME))));
                stringBuffer.append_("->TransformFactory");
                this.logUtil.put(JR.toString(stringBuffer), this, this.commonStrings.GET_INSTANCE, e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual TransformInterface getInstance(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface)
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY))
            {
                this.logUtil.putF(JR.cat("Creating Transform: ", JR.str(transformInfoInterface.getName())), this, "getInstance(TransformInfoInterface)");
            }
            Object anyType = TransformInfoObjectFactory.getInstance().getInstance(abeClientInformation, transformInfoInterface);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY))
            {
                this.logUtil.putF(JR.cat("Created Transform: ", JR.str(transformInfoInterface.getName())), this, "getInstance(TransformInfoInterface)");
            }
            return ((TransformInterface)(Object)(anyType));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(TransformInfoInterface)", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

