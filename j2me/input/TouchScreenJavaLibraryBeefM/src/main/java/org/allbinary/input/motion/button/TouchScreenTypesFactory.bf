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

    public class TouchScreenTypesFactory
    {
        public TouchScreenType FINGER;
        public TouchScreenType NOTOUCH;
        public TouchScreenType STYLUS;
        public TouchScreenType UNDEFINED;
        public static TouchScreenTypesFactory instance;

        static this()
        {
            TouchScreenTypesFactory.instance = new TouchScreenTypesFactory();
        }

        public this()
        {
            this.jfields_TouchScreenTypesFactory();
        }

        public void jfields_TouchScreenTypesFactory()
        {
            this.FINGER = new TouchScreenType("Finger");
            this.NOTOUCH = new TouchScreenType("No Touch");
            this.STYLUS = new TouchScreenType("Stylus");
            this.UNDEFINED = new TouchScreenType("Undefined");
        }
    

        public static TouchScreenTypesFactory getInstance()
        {
        return TouchScreenTypesFactory.instance;
        }
    }
}

