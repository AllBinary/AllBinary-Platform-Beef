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

    public class TransformGeneratorUtil
    {
        public LogUtil logUtil;
        public static TransformGeneratorUtil instance;

        static this()
        {
            TransformGeneratorUtil.instance = new TransformGeneratorUtil();
        }

        public void jfields_TransformGeneratorUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static TransformGeneratorUtil getInstance()
        {
        return TransformGeneratorUtil.instance;
        }
    

        public this()
        {
            this.jfields_TransformGeneratorUtil();
        }
    

        public virtual void generate(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface, TransformInfoInterface ownerTransformInfoInterface)
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("Generating View: ", JR.str(transformInfoInterface.getName())), this, "generate()");
            }
            TransformInterface componentInterface = TransformFactory.getInstance().getInstance(abeClientInformation, transformInfoInterface.getName(), ownerTransformInfoInterface);
            String result = componentInterface.view();
            TransformInfoHttpInterface httpTransformInfoInterface = ((TransformInfoHttpInterface)(Object)(componentInterface.getTransformInfoInterface()));
            InputOutputTypeData inputOutputTypeData = InputOutputTypeData.getInstance();
            if (JString.indexOf(result, "<HTML>") >= 0)
            {
                httpTransformInfoInterface.getPropertiesHashMap().put(inputOutputTypeData.NAME, inputOutputTypeData.DEFAULT);
            }
            else
            {
                httpTransformInfoInterface.getPropertiesHashMap().put(inputOutputTypeData.NAME, inputOutputTypeData.DEFAULT_FRAGMENT);
            }
            new StoreFileGenerator(componentInterface.getTransformInfoInterface()).process(result);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put("Failed to generate a view", this, "generate()", e);
            }
            { JR.Throw(e); return; }
        }
        }
    

        public virtual void generate(AbeClientInformationInterface abeClientInformation, TransformInfoDomNode transformInfoDomNode, TransformInfoInterface ownerTransformInfoInterface)
        {
        this.generate(abeClientInformation, transformInfoDomNode.getTransformInfoInterface(), ownerTransformInfoInterface);
        }
    }
}

