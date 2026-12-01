// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class NoHardwareComponent : HardwareComponentInterface
    {
        public static NoHardwareComponent instance;

        static this()
        {
            NoHardwareComponent.instance = new NoHardwareComponent();
        }

        public this()
        {
        }
    

        public static NoHardwareComponent getInstance()
        {
        return NoHardwareComponent.instance;
        }
    

        public virtual bool compareTo(HardwareComponentInterface componentInterface)
        {
        if (JR.same(this, componentInterface))
        {
            return true;
        }
        return false;
        }
    

        public override String toString()
        {
        return StringUtil.getInstance().NULL_STRING;
        }
    }
}

