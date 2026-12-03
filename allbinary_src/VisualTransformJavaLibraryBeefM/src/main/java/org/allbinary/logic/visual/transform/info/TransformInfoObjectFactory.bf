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

    public class TransformInfoObjectFactory
    {
        public LogUtil logUtil;
        public static TransformInfoObjectFactory instance;

        static this()
        {
            TransformInfoObjectFactory.instance = new TransformInfoObjectFactory();
        }

        public void jfields_TransformInfoObjectFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static TransformInfoObjectFactory getInstance()
        {
        return TransformInfoObjectFactory.instance;
        }
    

        public this()
        {
            this.jfields_TransformInfoObjectFactory();
        }
    

        public virtual TransformInterface getInstance(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface)
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.putF(JR.cat("Creating View: ", JR.str(transformInfoInterface.getName())), this, commonStrings.GET_INSTANCE);
            }
            Object[] params_ = new Object[1];
            String[] classes = new String[1];
            classes[0] = "TransformInfoInterface";
            params_[0] = ((Object)(transformInfoInterface));
            TransformInterface anyType = ((TransformInterface)(Object)(AbeFactory.getInstance().getInstance(abeClientInformation, transformInfoInterface.getObjectFile(), classes, params_)));
            if (anyType == null)
            {
                if (transformInfoInterface != null)
                {
                    StringMaker stringBuffer = new StringMaker();
                    stringBuffer.append_("\nNo Such View Name: ");
                    stringBuffer.append_(transformInfoInterface.getName());
                    stringBuffer.append_("\nNo Such View Object: ");
                    stringBuffer.append_(transformInfoInterface.getObjectFile());
                    { JR.Throw(new JException(JR.toString(stringBuffer))); return default; }
                }
                else
                {
                    { JR.Throw(new JException("No Such View Object since transformInfo is null")); return default; }
                }
            }
            return anyType;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            String error = "Failed To Get Instance: ";
            if (transformInfoInterface != null)
            {
                error = JR.cat(JR.str(error), JR.str(transformInfoInterface.getName()));
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(error, this, commonStrings.GET_INSTANCE, e);
            }
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed To Get Instance: ";
            if (transformInfoInterface != null)
            {
                error = JR.cat(JR.str(error), JR.str(transformInfoInterface.getName()));
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(error, this, commonStrings.GET_INSTANCE, e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

