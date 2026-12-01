// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2002 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot  
namespace AllBinary
{

    public class FakeLayerManager : AllBinaryGameLayerManager, GeographicMapCompositeInterface
    {
        public BasicGeographicMap[] geographicMapInterfaceArray;
        public GeographicMapCellType[] cachedGeographicMapCellTypes;

        public void jfields_FakeLayerManager()
        {
            this.geographicMapInterfaceArray = BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY;
            this.cachedGeographicMapCellTypes = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY;
        }
    

        public this(GameInfo gameInfo) : base(BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE, gameInfo)
        {
            this.jfields_FakeLayerManager();
        
        }
    

        public virtual BasicGeographicMap[] getGeographicMapInterface()
        {
        return this.geographicMapInterfaceArray;
        }
    

        public virtual void setGeographicMapInterface(BasicGeographicMap[] geographicMapInterfaceArray)
        {
        this.geographicMapInterfaceArray = geographicMapInterfaceArray;
        this.cachedGeographicMapCellTypes = new GeographicMapCellType[((int32)this.geographicMapInterfaceArray.Count)];
        }
    

        public virtual GeographicMapCellType[] geographicMapCellTypeArray()
        {
        return this.cachedGeographicMapCellTypes;
        }
    }
}

