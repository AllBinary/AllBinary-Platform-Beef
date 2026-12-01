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

    public class HealthResources
    {
        public String RESOURCE;
        public static HealthResources SINGLETON;

        static this()
        {
            HealthResources.SINGLETON = new HealthResources();
        }

        public void jfields_HealthResources()
        {
            this.RESOURCE = "health_drop_20_by_20.png";
        }
    

        public this()
        {
            this.jfields_HealthResources();
        }
    

        public static HealthResources getInstance()
        {
        return HealthResources.SINGLETON;
        }
    }
}

