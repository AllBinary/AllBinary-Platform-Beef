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

    public class TransformInfoObjectConfigGeneratorFactory : TransformInfoObjectConfigGeneratorFactoryInterface
    {
        public LogUtil logUtil;
        public static TransformInfoObjectConfigGeneratorFactory instance;

        static this()
        {
            TransformInfoObjectConfigGeneratorFactory.instance = new TransformInfoObjectConfigGeneratorFactory();
        }

        public void jfields_TransformInfoObjectConfigGeneratorFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static TransformInfoObjectConfigGeneratorFactory getInstance()
        {
        return TransformInfoObjectConfigGeneratorFactory.instance;
        }
    

        public this()
        {
            this.jfields_TransformInfoObjectConfigGeneratorFactory();
        }
    

        public virtual TransformInfoObjectConfigGenerator getInstance(TransformInfoInterface transformInfoInterface)
        {
        String type = ((String)(Object)(transformInfoInterface.getObjectConfigInterface().getOutputTypeName()));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(JR.cat("Generating Instance for type: ", JR.str(type)), this, commonStrings.GET_INSTANCE);
        }
        if (((type == null) || (JString.compareTo(type, InputOutputTypeData.getInstance().RESPONSE) == 0)) || transformInfoInterface.isChild())
        {
            return new BasicGenerator();
        }
        else if (JString.compareTo(type, InputOutputTypeData.getInstance().FILE) == 0)
        {
            return new StoreFileGenerator(transformInfoInterface);
        }
        else
        {
            { JR.Throw(new JException("No Such TransformInfoObjectConfigGenerator Type")); return default; }
        }
        }
    }
}

