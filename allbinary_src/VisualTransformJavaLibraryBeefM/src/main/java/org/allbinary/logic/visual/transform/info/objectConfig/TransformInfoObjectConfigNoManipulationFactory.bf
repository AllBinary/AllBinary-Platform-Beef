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

    public class TransformInfoObjectConfigNoManipulationFactory
    {
        public LogUtil logUtil;
        public static TransformInfoObjectConfigNoManipulationFactory instance;

        static this()
        {
            TransformInfoObjectConfigNoManipulationFactory.instance = new TransformInfoObjectConfigNoManipulationFactory();
        }

        public void jfields_TransformInfoObjectConfigNoManipulationFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static TransformInfoObjectConfigNoManipulationFactory getInstance()
        {
        return TransformInfoObjectConfigNoManipulationFactory.instance;
        }
    

        public this()
        {
            this.jfields_TransformInfoObjectConfigNoManipulationFactory();
        }
    

        public virtual TransformInfoObjectConfigInterface getInstance(TransformInfoInterface transformInfoInterface, AbPath objectConfigFileAbPath)
        {
        {
            TransformInfoObjectConfigData transformInfoObjectConfigData = TransformInfoObjectConfigData.getInstance();
            String data = new CryptFileReader(transformInfoObjectConfigData.UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION).get(objectConfigFileAbPath);
            return new TransformInfoObjectConfig(transformInfoInterface, DomDocumentHelper.create(data));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Could Not Load Object Config", this, commonStrings.GET_INSTANCE, e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

