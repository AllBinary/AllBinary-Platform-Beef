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

    public class StoreCustomizerComponentUtil
    {
        public LogUtil logUtil;
        public static StoreCustomizerComponentUtil instance;

        static this()
        {
            StoreCustomizerComponentUtil.instance = new StoreCustomizerComponentUtil();
        }

        public void jfields_StoreCustomizerComponentUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static StoreCustomizerComponentUtil getInstance()
        {
        return StoreCustomizerComponentUtil.instance;
        }
    

        public this()
        {
            this.jfields_StoreCustomizerComponentUtil();
        }
    

        public virtual String generate(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Generating Modified Views For: ", JR.str(transformInfoInterface.getName())), this, "generateModifiedViews()");
        }
        CustomizerUtil customizerUtil = CustomizerUtil.getInstance();
        BasicArrayList allCustomizedViews = customizerUtil.getTransformInfoObjectConfigGroupComponentNodes(transformInfoInterface);
        int32 size = allCustomizedViews.size();
        for (int32 index = 0; index < size; index++)
        {
            TransformInfo nextTransformInfoInterface = ((TransformInfo)(Object)(allCustomizedViews.get(index)));
            BasicArrayList allViewsToBeModified = customizerUtil.getTransformInfoObjectConfigComponentNodesToCustomize(transformInfoInterface, nextTransformInfoInterface);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("View or component that was modified by a Customizer: ", JR.str(nextTransformInfoInterface.getName())), this, "generateModifiedViews()");
            }
            this.generate(abeClientInformation, transformInfoInterface, allViewsToBeModified);
        }
        return StringUtil.getInstance().EMPTY_STRING;
        }
    

        public void generate(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface, BasicArrayList allViewsToBeModifiedVector)
        {
        CustomizerUtil customizerUtil = CustomizerUtil.getInstance();
        int32 size = allViewsToBeModifiedVector.size();
        for (int32 index = 0; index < size; index++)
        {
            TransformInfo nextTransformInfoInterface = ((TransformInfo)(Object)(allViewsToBeModifiedVector.get(index)));
            TransformInfoInterface specifiedTransformInfoInterface = customizerUtil.getTransformInfoInterfaceToCustomize(transformInfoInterface, nextTransformInfoInterface);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("Retrieved: ", JR.str(specifiedTransformInfoInterface.getName())), this, "generateModifiedViews()");
            }
            TransformGeneratorUtil.getInstance().generate(abeClientInformation, nextTransformInfoInterface, specifiedTransformInfoInterface);
        }
        }
    }
}

