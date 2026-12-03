// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class WaypointPathRunnableBase : RunnableInterface, PriorityRunnable
    {
        public LayerDistanceUtil layerDistanceUtil;
        public PathFindingLayerInterface pathFindingLayer;
        public PathFindingLayerInterface targetPathFindingLayer;
        public int32 priorityP;
        public bool runningP;

        public this()
        {
            this.jfields_WaypointPathRunnableBase();
        }

        public void jfields_WaypointPathRunnableBase()
        {
            this.layerDistanceUtil = LayerDistanceUtil.getInstance();
            this.pathFindingLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
            this.targetPathFindingLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
            this.priorityP = JInteger.MAX_VALUE;
        }
    

        public virtual bool isRunning()
        {
        return this.runningP;
        }
    

        public virtual void setRunning(bool isRunning)
        {
        this.runningP = isRunning;
        }
    

        public virtual void setThread(Thread thread)
        {
        }
    

        public virtual void setTargetLayer(PathFindingLayerInterface waypointLayer)
        {
        this.targetPathFindingLayer = waypointLayer;
        this.setPriority();
        }
    

        public virtual void setPriority()
        {
        AllBinaryLayer pathFindingLayer = ((AllBinaryLayer)(Object)(this.pathFindingLayer));
        AllBinaryLayer targetLayer = ((AllBinaryLayer)(Object)(this.targetPathFindingLayer));
        if (targetLayer != null)
        {
            int32 distance = this.layerDistanceUtil.getDistance(targetLayer, pathFindingLayer);
            int32 distanceCategory = distance / 70;
            this.priorityP = distanceCategory;
        }
        }
    

        public virtual PathFindingLayerInterface getTargetLayer()
        {
        return this.targetPathFindingLayer;
        }
    

        public virtual void setUnitLayer(PathFindingLayerInterface unitLayer)
        {
        this.pathFindingLayer = unitLayer;
        }
    

        public virtual int32 getPriority()
        {
        return this.priorityP;
        }
    

        public virtual bool isDone()
        {
        return true;
        }
    

        public virtual void run()
        {
        }
    

        public virtual void reset()
        {
        }
    }
}

