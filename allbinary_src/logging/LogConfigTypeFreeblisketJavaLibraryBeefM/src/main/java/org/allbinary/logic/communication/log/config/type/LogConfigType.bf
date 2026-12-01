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

    public class LogConfigType
    {
        public LogUtil logUtil;
        public String name;
        public String description;
        public static BasicArrayList availableLogConfigTypes;

        static this()
        {
            LogConfigType.availableLogConfigTypes = new BasicArrayListD();
        }

        public void jfields_LogConfigType()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(String name, String description)
        {
            this.jfields_LogConfigType();
        this.name = name;
        this.description = description;
        LogConfigType.availableLogConfigTypes.add(this);
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual String getDescription()
        {
        return this.description;
        }
    

        public virtual void setName(String value)
        {
        this.name = value;
        }
    

        public virtual void setDescription(String value)
        {
        this.description = value;
        }
    }
}

