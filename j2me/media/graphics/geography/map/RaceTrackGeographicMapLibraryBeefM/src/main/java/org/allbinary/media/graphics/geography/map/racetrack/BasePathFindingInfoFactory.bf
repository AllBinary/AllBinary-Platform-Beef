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

    public class BasePathFindingInfoFactory
    {
        public LogUtil logUtil;

        public this()
        {
            this.jfields_BasePathFindingInfoFactory();
        }

        public void jfields_BasePathFindingInfoFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public virtual void init(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int32[][] mapArray)
        {
        // Java local class RaceTrackGeographicMapCellPositionFactoryInitVisitor is not converted
        geographicMapInterface.getGeographicMapCellPositionFactory().visit(new RaceTrackGeographicMapCellPositionFactoryInitVisitor(this, geographicMapInterface, pathFindingInfo, mapArray));
        }
    

        public void addStartPathFindingNode(PathFindingInfo pathFindingInfo, GeographicMapCellPosition startGeographicMapCellPosition)
        {
        pathFindingInfo.addStartPathFindingNode(new PathFindingNode(NullUtil.getInstance().NULL_OBJECT, startGeographicMapCellPosition));
        }
    

        public void addEndPathFindingNode(PathFindingInfo pathFindingInfo, GeographicMapCellPosition endGeographicMapCellPosition)
        {
        pathFindingInfo.addEndPathFindingNode(new PathFindingNode(NullUtil.getInstance().NULL_OBJECT, endGeographicMapCellPosition));
        }
    

        public virtual PathFindingInfo getInstancePathFindingInfo(BasicGeographicMap geographicMapInterface, int32[][] graphArray)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

