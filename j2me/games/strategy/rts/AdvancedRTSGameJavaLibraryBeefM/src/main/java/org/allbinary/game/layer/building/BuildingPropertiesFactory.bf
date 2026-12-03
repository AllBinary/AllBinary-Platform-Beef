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

    public class BuildingPropertiesFactory
    {
        public Paintable damageFloatersPaintableInterface;
        public static BuildingPropertiesFactory instance;

        static this()
        {
            BuildingPropertiesFactory.instance = new BuildingPropertiesFactory();
        }

        public this()
        {
            this.jfields_BuildingPropertiesFactory();
        }

        public void jfields_BuildingPropertiesFactory()
        {
            this.damageFloatersPaintableInterface = NullPaintable.getInstance();
        }
    

        public static BuildingPropertiesFactory getInstance()
        {
        return BuildingPropertiesFactory.instance;
        }
    

        public virtual int32 getEfficiencyPerLevel(BuildingLayer buildingLayer)
        {
        return (10000 / buildingLayer.getMaxLevel()) + (10000 % buildingLayer.getMaxLevel());
        }
    

        public virtual DamageFloaters getDamageFloaters(BuildingLayer buildingLayer)
        {
        DamageFloaters damageFloaters = DamageFloaters.getInstance();
        if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().DAMAGE_FLOATERS))
        {
            damageFloaters = new PtsDamageFloaters(buildingLayer);
            this.damageFloatersPaintableInterface = damageFloaters;
        }
        else
        {
            damageFloaters = new DamageFloaters();
        }
        return damageFloaters;
        }
    

        public virtual Paintable getHealthBar(BuildingLayer buildingLayer)
        {
        Paintable healthBar = NullPaintable.getInstance();
        if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().HEALTH_BARS))
        {
            healthBar = new HealthBar(buildingLayer, buildingLayer.getHealthInterface(), new HealthBarTwodAnimation(((AllBinaryLayer)(Object)(buildingLayer)), BasicHudFactory.getInstance().BOTTOMLEFT), -1);
        }
        return healthBar;
        }
    

        public virtual ABHashtable getHashtable()
        {
        return StdUtil.getInstance().createHashtable();
        }
    

        public virtual TrackingEvent getTrackingEvent(BuildingLayer buildingLayer)
        {
        return new TrackingEvent(buildingLayer);
        }
    }
}

