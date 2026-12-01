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

    public class NoHardware : HardwareInterface
    {
        public static HardwareInterface instance;

        static this()
        {
            NoHardware.instance = new NoHardware();
        }

        public this()
        {
        }
    

        public static HardwareInterface getInstance()
        {
        return NoHardware.instance;
        }
    

        public virtual HardwareComponentInterface getComponent(int32 index)
        {
        return NoHardwareComponent.getInstance();
        }
    

        public override String toString()
        {
        return "No Hardware";
        }
    

        public virtual bool compareTo(HardwareInterface hardwareInterface)
        {
        return true;
        }
    

        public virtual ABHashtable difference(HardwareInterface hardwareInterface)
        {
        return StdUtil.getInstance().NULL_TABLE;
        }
    }
}

