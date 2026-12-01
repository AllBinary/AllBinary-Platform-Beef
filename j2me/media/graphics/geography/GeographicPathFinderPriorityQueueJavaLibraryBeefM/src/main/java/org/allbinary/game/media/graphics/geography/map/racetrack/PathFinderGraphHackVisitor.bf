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

    public class PathFinderGraphHackVisitor : BasePathFinderGraphVisitor
    {
    

        public this(BasicGeographicMap geographicMapInterface, int32 edgeMinimum, int32 minPathWeight, int32 maxPathWeight) : base(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)
        {
        
        }
    

        public override void visit(Object graph, BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList)
        {
        this.fixStart(graph, startPathFindingNodeList);
        this.fixEnd(graph, endPathFindingNodeList);
        this.fixOverPassEdges(graph);
        }
    

        public void fixStart(Object graph, BasicArrayList startPathFindingNodeList)
        {
        }
    

        public void fixEnd(Object graph, BasicArrayList endPathFindingNodeList)
        {
        }
    

        public void fixOverPassEdges(Object graph)
        {
        }
    

        public override void fixPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, BasicArrayList pathList)
        {
        }
    

        public void removeOverPassEdges(BasicArrayList pathList)
        {
        }
    

        public override bool isValid(Object graphPath)
        {
        return false;
        }
    }
}

