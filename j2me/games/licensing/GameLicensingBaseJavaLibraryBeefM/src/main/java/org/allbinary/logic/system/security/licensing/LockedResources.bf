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

    public class LockedResources
    {
        public String LOCKED_DEMO_GAME_FEATURE_RESOURCE;
        public static LockedResources instance;

        static this()
        {
            LockedResources.instance = new LockedResources();
        }

        public this()
        {
            this.jfields_LockedResources();
        }

        public void jfields_LockedResources()
        {
            this.LOCKED_DEMO_GAME_FEATURE_RESOURCE = "/locked_demo_game_feature_64_by_64.png";
        }
    

        public static LockedResources getInstance()
        {
        return LockedResources.instance;
        }
    }
}

