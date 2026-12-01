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

    public class SimplePathFinderGraphVisitorFactory : PathFinderGraphVisitorFactoryBase
    {
        public int32 edgeMinimum;
        public int32 minPathWeight;
        public int32 maxPathWeight;
    

        public this(int32 edgeMinimum, int32 minPathWeight, int32 maxPathWeight)
        {
        this.edgeMinimum = edgeMinimum;
        this.minPathWeight = minPathWeight;
        this.maxPathWeight = maxPathWeight;
        }
    

        public override PathFinderGraphVisitorBase getInstance(BasicGeographicMap geographicMapInterface)
        {
        return new BasePathFinderGraphVisitor(geographicMapInterface, this.edgeMinimum, this.minPathWeight, this.maxPathWeight);
        }
    }
}

