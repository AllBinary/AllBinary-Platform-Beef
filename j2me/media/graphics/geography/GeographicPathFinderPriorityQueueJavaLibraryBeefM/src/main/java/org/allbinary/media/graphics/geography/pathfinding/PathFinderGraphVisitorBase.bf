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

    public class PathFinderGraphVisitorBase
    {

        public this()
        {
        }
    

        public virtual void visit(Object graph, BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual void fixPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, BasicArrayList pathList)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual bool isValid(Object graphPath)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual String getInvalidReason(Object graphPath)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

