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

    public class LifeResources
    {
        public String RESOURCE;
        public static LifeResources SINGLETON;

        static this()
        {
            LifeResources.SINGLETON = new LifeResources();
        }

        public void jfields_LifeResources()
        {
            this.RESOURCE = "life_drop_20_by_20.png";
        }
    

        public this()
        {
            this.jfields_LifeResources();
        }
    

        public static LifeResources getInstance()
        {
        return LifeResources.SINGLETON;
        }
    }
}

