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

    public class GenericViewTag : TransformTag
    {
        public LogUtil logUtil;
        public String output;
        public String file;

        public void jfields_GenericViewTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_GenericViewTag();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public virtual void setOutput(String value)
        {
        this.output = value;
        this.getPropertiesHashMap().put(InputOutputTypeData.getInstance().NAME, this.output);
        }
    

        public virtual void setFile(String value)
        {
        this.file = value;
        this.getPropertiesHashMap().put(InputOutputTypeData.getInstance().FILE, this.file);
        }
    }
}

