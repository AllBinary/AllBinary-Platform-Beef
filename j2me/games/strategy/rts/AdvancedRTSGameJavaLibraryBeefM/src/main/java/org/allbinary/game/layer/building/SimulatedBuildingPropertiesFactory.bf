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

    public class SimulatedBuildingPropertiesFactory : BuildingPropertiesFactory
    {
        public static SimulatedBuildingPropertiesFactory instanceC;

        static this()
        {
            SimulatedBuildingPropertiesFactory.instanceC = new SimulatedBuildingPropertiesFactory();
        }

        public this()
        {
        }
    

        public static SimulatedBuildingPropertiesFactory getInstance()
        {
        return SimulatedBuildingPropertiesFactory.instanceC;
        }
    

        public override int32 getEfficiencyPerLevel(BuildingLayer buildingLayer)
        {
        return 0;
        }
    

        public override DamageFloaters getDamageFloaters(BuildingLayer buildingLayer)
        {
        DamageFloaters damageFloaters = DamageFloaters.getInstance();
        this.damageFloatersPaintableInterface = damageFloaters;
        return damageFloaters;
        }
    

        public override Paintable getHealthBar(BuildingLayer buildingLayer)
        {
        return NullPaintable.getInstance();
        }
    

        public override ABHashtable getHashtable()
        {
        return StdUtil.getInstance().NULL_TABLE;
        }
    

        public override TrackingEvent getTrackingEvent(BuildingLayer buildingLayer)
        {
        return new TrackingEvent(TrackingEventHandler.getInstance());
        }
    }
}

