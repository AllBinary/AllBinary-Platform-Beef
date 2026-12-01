// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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

    public class AdvancedPlayerOwnedRTSLayers : PlayerOwnedRTSLayers
    {
        public BasicArrayList unitsList;
        public BasicArrayList waypointsList;
        public BasicArrayList buildingList;
        public BasicArrayList baseList;
        public BasicArrayList garrisonList;
        public BasicArrayList houseList;
        public BasicArrayList labList;
        public BasicArrayList factoryList;

        public this()
        {
            this.jfields_AdvancedPlayerOwnedRTSLayers();
        }

        public void jfields_AdvancedPlayerOwnedRTSLayers()
        {
            this.unitsList = new BasicArrayListD();
            this.waypointsList = new BasicArrayListD();
            this.buildingList = new BasicArrayListD();
            this.baseList = new BasicArrayListD();
            this.garrisonList = new BasicArrayListD();
            this.houseList = new BasicArrayListD();
            this.labList = new BasicArrayListD();
            this.factoryList = new BasicArrayListD();
        }
    

        public virtual void addUnit(RTSLayer rtsLayer)
        {
        this.unitsList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
        }
    

        public virtual void addWaypoint(RTSLayer rtsLayer)
        {
        this.waypointsList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
        }
    

        public virtual void addBase(RTSLayer rtsLayer)
        {
        this.baseList.add(rtsLayer);
        this.buildingList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
        }
    

        public virtual void addGarrison(RTSLayer rtsLayer)
        {
        this.garrisonList.add(rtsLayer);
        this.buildingList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
        }
    

        public virtual void addHouse(RTSLayer rtsLayer)
        {
        this.houseList.add(rtsLayer);
        this.buildingList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
        }
    

        public virtual void addLab(RTSLayer rtsLayer)
        {
        this.labList.add(rtsLayer);
        this.buildingList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
        }
    

        public virtual void addFactory(RTSLayer rtsLayer)
        {
        this.factoryList.add(rtsLayer);
        this.buildingList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
        }
    

        public virtual void removeUnit(AllBinaryGameLayer gameLayer)
        {
        this.unitsList.remove(gameLayer);
        this.rtsLayerList.remove(gameLayer);
        }
    

        public virtual void removeWaypoint(AllBinaryGameLayer gameLayer)
        {
        this.waypointsList.remove(gameLayer);
        this.rtsLayerList.remove(gameLayer);
        }
    

        public virtual BasicArrayList getUnitsList()
        {
        return this.unitsList;
        }
    

        public virtual BasicArrayList getWaypointsList()
        {
        return this.waypointsList;
        }
    

        public virtual BasicArrayList getBaseList()
        {
        return this.baseList;
        }
    

        public virtual BasicArrayList getGarrisonList()
        {
        return this.garrisonList;
        }
    

        public virtual BasicArrayList getHouseList()
        {
        return this.houseList;
        }
    

        public virtual BasicArrayList getLabList()
        {
        return this.labList;
        }
    

        public virtual BasicArrayList getFactoryList()
        {
        return this.factoryList;
        }
    

        public virtual int32 getTotalBuildings()
        {
        return (((this.baseList.size() + this.garrisonList.size()) + this.houseList.size()) + this.labList.size()) + this.factoryList.size();
        }
    

        public virtual void removeBuilding(AllBinaryGameLayer layerInterface)
        {
        this.buildingList.add(layerInterface);
        if (this.getBaseList().remove(layerInterface))
        {
            this.rtsLayerList.remove(layerInterface);
        }
        else if (this.getFactoryList().remove(layerInterface))
        {
            this.rtsLayerList.remove(layerInterface);
        }
        else if (this.getGarrisonList().remove(layerInterface))
        {
            this.rtsLayerList.remove(layerInterface);
        }
        else if (this.getLabList().remove(layerInterface))
        {
            this.rtsLayerList.remove(layerInterface);
        }
        else if (this.getHouseList().remove(layerInterface))
        {
            this.rtsLayerList.remove(layerInterface);
        }
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(base.toString());
        stringBuffer.append_(" Bases: ");
        stringBuffer.appendint(this.getBaseList().size());
        stringBuffer.append_(" Factory: ");
        stringBuffer.appendint(this.getFactoryList().size());
        stringBuffer.append_(" Garrison: ");
        stringBuffer.appendint(this.getGarrisonList().size());
        stringBuffer.append_(" Labs: ");
        stringBuffer.appendint(this.getLabList().size());
        stringBuffer.append_(" Houses: ");
        stringBuffer.appendint(this.getHouseList().size());
        stringBuffer.append_(" Waypoints: ");
        stringBuffer.appendint(this.getWaypointsList().size());
        stringBuffer.append_(" Units: ");
        stringBuffer.appendint(this.getUnitsList().size());
        return JR.toString(stringBuffer);
        }
    

        public virtual BasicArrayList getBuildingList()
        {
        return this.buildingList;
        }
    }
}

