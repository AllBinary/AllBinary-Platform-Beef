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

    public class DamageFloaters : Paintable
    {
        public static DamageFloaters SINGLETON;

        static this()
        {
            DamageFloaters.SINGLETON = new DamageFloaters();
        }

        public this()
        {
        }
    

        public static DamageFloaters getInstance()
        {
        return DamageFloaters.SINGLETON;
        }
    

        public virtual void add(int32 damage)
        {
        }
    }
}

