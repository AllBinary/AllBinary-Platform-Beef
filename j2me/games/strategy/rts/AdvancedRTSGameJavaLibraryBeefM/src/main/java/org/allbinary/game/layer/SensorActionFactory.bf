// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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

    public class SensorActionFactory
    {
        public SensorAction ATTACK;
        public SensorAction EVADE;
        public static SensorActionFactory instance;

        static this()
        {
            SensorActionFactory.instance = new SensorActionFactory();
        }

        public void jfields_SensorActionFactory()
        {
            this.ATTACK = new SensorAction("Attack");
            this.EVADE = new SensorAction("Evade");
        }
    

        public static SensorActionFactory getInstance()
        {
        return SensorActionFactory.instance;
        }
    

        public this()
        {
            this.jfields_SensorActionFactory();
        }
    }
}

