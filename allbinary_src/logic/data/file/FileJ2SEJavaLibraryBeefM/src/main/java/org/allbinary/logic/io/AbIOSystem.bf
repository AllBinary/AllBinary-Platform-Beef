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

    public class AbIOSystem
    {
        public String type;
        public static AbIOSystem instance;

        static this()
        {
            AbIOSystem.instance = new AbIOSystem();
        }

        public this()
        {
            this.jfields_AbIOSystem();
        }

        public void jfields_AbIOSystem()
        {
            this.type = "java.io";
        }
    

        public static AbIOSystem getInstance()
        {
        return AbIOSystem.instance;
        }
    

        public virtual String getType()
        {
        return this.type;
        }
    

        public virtual bool isType(String type)
        {
        if (JString.compareTo(this.type, type) == 0)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    }
}

