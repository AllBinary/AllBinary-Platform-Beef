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

    public class WaypointBase : EventListenerInterface
    {
        public BasicArrayList connectedWaypointList;
        public Sound sound;
        public AllBinaryGameLayerManager allBinaryGameLayerManagerP;
        public static WaypointBase NULL_WAYPOINT_BASE;

        static this()
        {
            WaypointBase.NULL_WAYPOINT_BASE = new WaypointBase(NoSound.getInstance());
        }

        public void jfields_WaypointBase()
        {
            this.connectedWaypointList = new BasicArrayListD();
            this.allBinaryGameLayerManagerP = AllBinaryGameLayerManager.getNullInstance();
        }
    

        public this(Sound sound)
        {
            this.jfields_WaypointBase();
        this.sound = sound;
        }
    

        public virtual Sound getSound()
        {
        return this.sound;
        }
    

        public virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
        {
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager;
        }
    

        public virtual BasicArrayList getConnectedWaypointList()
        {
        return this.connectedWaypointList;
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual PathFindingInfo getPathFindingInfo(GeographicMapCellPosition geographicMapCellPosition)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual BasicArrayList getPathsList(GeographicMapCellPosition geographicMapCellPosition, PathFindingInfo pathFindingInfo, MultipassState multipassState)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual BasicArrayList getPathsListRunnable(GeographicMapCellPosition geographicMapCellPosition)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual BasicArrayList getPathsListFromCacheOnly(GeographicMapCellPosition geographicMapCellPosition)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void visit(PathFindingLayerInterface unitLayer)
        {
        }
    

        public virtual void reset()
        {
        }
    

        public virtual int32 getType()
        {
        return 0;
        }
    }
}

