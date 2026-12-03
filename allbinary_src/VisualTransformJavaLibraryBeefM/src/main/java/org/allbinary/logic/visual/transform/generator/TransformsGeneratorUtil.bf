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

    public class TransformsGeneratorUtil
    {
        public LogUtil logUtil;
        public static TransformsGeneratorUtil instance;

        static this()
        {
            TransformsGeneratorUtil.instance = new TransformsGeneratorUtil();
        }

        public void jfields_TransformsGeneratorUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static TransformsGeneratorUtil getInstance()
        {
        return TransformsGeneratorUtil.instance;
        }
    

        public this()
        {
            this.jfields_TransformsGeneratorUtil();
        }
    

        public virtual String generateComponentsFromObjectConfig(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface, String group)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Started Group: ", JR.str(group)), this, "generateComponentsFromObjectConfig(2)");
        }
        TransformInfoObjectConfigInterface transformInfoObjectConfigInterface = transformInfoInterface.getObjectConfigInterface();
        String result = this.generateComponentsFromObjectConfig(abeClientInformation, transformInfoObjectConfigInterface, transformInfoInterface, group);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("End Group: ", JR.str(group)), this, "generateComponentsFromObjectConfig(2)");
        }
        return result;
        }
    

        public virtual String generateComponentsFromObjectConfig(AbeClientInformationInterface abeClientInformation, TransformInfoObjectConfigInterface transformInfoObjectConfigInterface, TransformInfoInterface transformInfoInterface, String group)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Started Group: ", JR.str(group)), this, "generateComponentsFromObjectConfig()");
        }
        BasicArrayList transformInfoObjectConfigComponentVector = transformInfoObjectConfigInterface.getTransformsGroup(group);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Processing ");
            stringBuffer.appendint(transformInfoObjectConfigComponentVector.size());
            stringBuffer.append_(" Components Group: ");
            stringBuffer.append_(group);
            this.logUtil.putF(JR.toString(stringBuffer), this, "generateComponentsFromObjectConfig()");
        }
        if (transformInfoObjectConfigComponentVector.size() < 1)
        {
            { JR.Throw(new JException("No Pages Generated For Template.")); return default; }
        }
        int32 size = transformInfoObjectConfigComponentVector.size();
        for (int32 index = 0; index < size; index++)
        {
            TransformInfoDomNode transformInfoObjectConfigComponent = ((TransformInfoDomNode)(Object)(transformInfoObjectConfigComponentVector.get(index)));
            TransformGeneratorUtil.getInstance().generate(abeClientInformation, transformInfoObjectConfigComponent, transformInfoInterface);
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Done Group: ", JR.str(group)), this, "generateComponentsFromObjectConfig()");
        }
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("<!-- Generated all template views successfully for View: ");
        stringBuffer.append_(transformInfoInterface.getName());
        stringBuffer.append_("-->");
        return JR.toString(stringBuffer);
        }
    }
}

