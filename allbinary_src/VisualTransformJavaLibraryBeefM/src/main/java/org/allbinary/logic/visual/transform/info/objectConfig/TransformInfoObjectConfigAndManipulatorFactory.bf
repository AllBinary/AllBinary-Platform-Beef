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

    public class TransformInfoObjectConfigAndManipulatorFactory : TransformInfoObjectConfigAndManipulatorFactoryBase
    {
        public LogUtil logUtil;
        public static TransformInfoObjectConfigAndManipulatorFactory instance;

        static this()
        {
            TransformInfoObjectConfigAndManipulatorFactory.instance = new TransformInfoObjectConfigAndManipulatorFactory();
        }

        public void jfields_TransformInfoObjectConfigAndManipulatorFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static TransformInfoObjectConfigAndManipulatorFactory getInstance()
        {
        return TransformInfoObjectConfigAndManipulatorFactory.instance;
        }
    

        public this()
        {
            this.jfields_TransformInfoObjectConfigAndManipulatorFactory();
        }
    

        public override TransformInfoObjectConfigInterface getInstance(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface, AbPath objectConfigFileAbPath)
        {
        {
            String data = new CryptFileReader(TransformInfoObjectConfigData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION).get(objectConfigFileAbPath);
            return this.getInstance(abeClientInformation, transformInfoInterface, DomDocumentHelper.create(data));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Could Not Load Object Config", TransformInfoObjectConfigAndManipulatorFactory.getInstance(), this.commonStrings.GET_INSTANCE, e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public override TransformInfoObjectConfigInterface getInstance(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface)
        {
        {
            StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
            if ((transformInfoInterface != null) && (!(stringValidationUtil.isEmpty(transformInfoInterface.getStoreName()))))
            {
                return ((TransformInfoObjectConfigInterface)(Object)(new GenericStoreTransformInfoObjectConfig(abeClientInformation, transformInfoInterface)));
            }
            else
            {
                return ((TransformInfoObjectConfigInterface)(Object)(new TransformInfoObjectConfig(transformInfoInterface)));
            }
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
                this.logUtil.put(this.commonStrings.EXCEPTION, TransformInfoObjectConfigAndManipulatorFactory.getInstance(), this.commonStrings.GET_INSTANCE, e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public override TransformInfoObjectConfigInterface getInstance(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface, Document document)
        {
        {
            StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
            if ((transformInfoInterface != null) && (!(stringValidationUtil.isEmpty(transformInfoInterface.getStoreName()))))
            {
                return ((TransformInfoObjectConfigInterface)(Object)(new GenericStoreTransformInfoObjectConfig(abeClientInformation, transformInfoInterface, document)));
            }
            else
            {
                return ((TransformInfoObjectConfigInterface)(Object)(new TransformInfoObjectConfig(transformInfoInterface, document)));
            }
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
                this.logUtil.put(this.commonStrings.EXCEPTION, TransformInfoObjectConfigAndManipulatorFactory.getInstance(), "getInstance(document)", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

