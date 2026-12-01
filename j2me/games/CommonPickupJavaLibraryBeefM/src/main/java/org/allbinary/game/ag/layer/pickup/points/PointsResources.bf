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

    public class PointsResources
    {
        public String RESOURCE;
        public String RESOURCE_2;
        public String RESOURCE_3;
        public String RESOURCE_4;
        public static PointsResources SINGLETON;

        static this()
        {
            PointsResources.SINGLETON = new PointsResources();
        }

        public void jfields_PointsResources()
        {
            this.RESOURCE = "points_drop_20_by_20.png";
            this.RESOURCE_2 = "points_2_drop_20_by_20.png";
            this.RESOURCE_3 = "points_3_drop_20_by_20.png";
            this.RESOURCE_4 = "points_4_drop_20_by_20.png";
        }
    

        public this()
        {
            this.jfields_PointsResources();
        }
    

        public static PointsResources getInstance()
        {
        return PointsResources.SINGLETON;
        }
    }
}

