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

    public class PrimaryWaypointHelper
    {
        public PathFindingLayerInterface waypointLayer;
        public static PrimaryWaypointHelper instance;

        static this()
        {
            PrimaryWaypointHelper.instance = new PrimaryWaypointHelper();
        }

        public void jfields_PrimaryWaypointHelper()
        {
            this.waypointLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
        }
    

        public static PrimaryWaypointHelper getInstance()
        {
        return PrimaryWaypointHelper.instance;
        }
    

        public this()
        {
            this.jfields_PrimaryWaypointHelper();
        }
    

        public virtual PathFindingLayerInterface getWaypointLayer()
        {
        return this.waypointLayer;
        }
    

        public virtual void setWaypointLayer(WaypointLayer waypointLayer)
        {
        this.waypointLayer = waypointLayer;
        }
    }
}

