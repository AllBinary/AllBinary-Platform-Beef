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

    public class SoftwareInformation
    {
        public String name;
        public String shortName;
        public String version;
    

        public this(String name, String version, String shortName)
        {
        this.name = name;
        this.version = version;
        this.shortName = JR.toString(new StringMaker().append_(shortName).append_(KotlinUtil.getShortName()));
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual String getVersion()
        {
        return this.version;
        }
    

        public virtual String toShortString()
        {
        return this.shortName;
        }
    

        public override String toString()
        {
        String NAME = "Name: ";
        String VERSION = "Version: ";
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(NAME);
        stringBuffer.append_(this.getName());
        stringBuffer.append_(CommonSeps.getInstance().SPACE);
        stringBuffer.append_(VERSION);
        stringBuffer.append_(this.getVersion());
        return JR.toString(stringBuffer);
        }
    }
}

