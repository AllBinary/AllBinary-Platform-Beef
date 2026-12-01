// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2007 AllBinary 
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

    public class TouchButtonUpgradeResource : TouchButtonResource
    {
        public static TouchButtonResource instance;

        static this()
        {
            TouchButtonUpgradeResource.instance = new TouchButtonUpgradeResource();
        }
    

        public static TouchButtonResource getInstance()
        {
        return TouchButtonUpgradeResource.instance;
        }
    

        public this() : base("/touch_button_upgrade_64_by_64.png", "/touch_button_upgrade_hint_64_by_64.png")
        {
        
        }
    }
}

