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

    public class RaceTrackGeographicMapCellType : GeographicMapCellType
    {
        public String name;
        public int32 travelCost;
    

        public this(String name, int32 type, int32 travelCost, int32 reset) : base(type, reset)
        {
        
        this.name = name;
        this.travelCost = travelCost;
        }
    

        public virtual int32 getTravelCost()
        {
        return this.travelCost;
        }
    }
}

