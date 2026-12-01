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

    public class HudResources
    {
        public String RESOURCE_LIFE;
        public String RESOURCE_HEALTH;
        public static HudResources instance;

        static this()
        {
            HudResources.instance = new HudResources();
        }

        public void jfields_HudResources()
        {
            this.RESOURCE_LIFE = "/hud_life_10_by_10.png";
            this.RESOURCE_HEALTH = "/hud_health_10_by_10.png";
        }
    

        public static HudResources getInstance()
        {
        return HudResources.instance;
        }
    

        public this()
        {
            this.jfields_HudResources();
        }
    }
}

