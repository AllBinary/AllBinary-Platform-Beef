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

    public class PathGenerator : PathGeneratorInterface
    {
        public static PathGenerator SINGLETON;

        static this()
        {
            PathGenerator.SINGLETON = new PathGenerator();
        }
    

        public static PathGenerator getInstance()
        {
        return PathGenerator.SINGLETON;
        }
    

        public this()
        {
        }
    

        public virtual void init(Object geographicMapInterface, int32 totalPaths)
        {
        }
    

        public virtual BasicArrayList getInstanceNoCache(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int32 totalPaths)
        {
        BasicArrayList geographicMapCellPositionBasicArrayList = this.create(geographicMapInterface, pathFindingInfo, totalPaths);
        return geographicMapCellPositionBasicArrayList;
        }
    

        public virtual BasicArrayList createList(BasicGeographicMap geographicMapInterface, GeographicMapCellHistory geographicMapCellHistory, PathFindingInfo pathFindingInfo, int32 totalPaths)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public BasicArrayList create(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int32 totalPaths)
        {
        BasicArrayList startPathFindingNodeList = pathFindingInfo.getStartPathFindingNodeList();
        BasicArrayList endPathFindingNodeList = pathFindingInfo.getEndPathFindingNodeList();
        GeographicPathFinderBase geographicPathFinderInterface = pathFindingInfo.getPathFinder();
        BasicArrayList geographicMapCellPositionBasicArrayList = geographicPathFinderInterface.searchTotalPath(startPathFindingNodeList, endPathFindingNodeList, totalPaths);
        return geographicMapCellPositionBasicArrayList;
        }
    

        public virtual BasicArrayList createN(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int32 totalPaths, MultipassState multipassState)
        {
        BasicArrayList startPathFindingNodeList = pathFindingInfo.getStartPathFindingNodeList();
        BasicArrayList endPathFindingNodeList = pathFindingInfo.getEndPathFindingNodeList();
        GeographicPathFinderBase geographicPathFinderInterface = pathFindingInfo.getPathFinder();
        BasicArrayList geographicMapCellPositionBasicArrayList = geographicPathFinderInterface.searchTotalPathN(startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState);
        return geographicMapCellPositionBasicArrayList;
        }
    

        public bool isValid(BasicArrayList pathList, GeographicMapCellHistory geographicMapCellHistory)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

