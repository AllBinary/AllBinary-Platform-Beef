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

    public class NullIntermissionEnableListener : IntermissionEnableListenerInterface
    {
        public static IntermissionEnableListenerInterface SINGLETON;

        static this()
        {
            NullIntermissionEnableListener.SINGLETON = new NullIntermissionEnableListener();
        }
    

        public static IntermissionEnableListenerInterface getInstance()
        {
        return NullIntermissionEnableListener.SINGLETON;
        }
    

        public this()
        {
        }
    

        public virtual void notifyIntermission(bool enable)
        {
        }
    }
}

