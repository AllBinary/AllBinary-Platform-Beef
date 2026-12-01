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

    public class TouchFeatureFactory
    {
        public TouchFeature TOUCH_ENABLED;
        public TouchFeature SHOW_SCREEN_BUTTONS;
        public TouchFeature AUTO_HIDE_SHOW_SCREEN_BUTTONS;
        public TouchFeature HIDE_SCREEN_BUTTONS;
        public static TouchFeatureFactory instance;

        static this()
        {
            TouchFeatureFactory.instance = new TouchFeatureFactory();
        }

        public void jfields_TouchFeatureFactory()
        {
            this.TOUCH_ENABLED = new TouchFeature("Touch Enabled");
            this.SHOW_SCREEN_BUTTONS = new TouchFeature("Show");
            this.AUTO_HIDE_SHOW_SCREEN_BUTTONS = new TouchFeature("Auto Hide (One Level)");
            this.HIDE_SCREEN_BUTTONS = new TouchFeature("Hide");
        }
    

        public static TouchFeatureFactory getInstance()
        {
        return TouchFeatureFactory.instance;
        }
    

        public this()
        {
            this.jfields_TouchFeatureFactory();
        }
    }
}

