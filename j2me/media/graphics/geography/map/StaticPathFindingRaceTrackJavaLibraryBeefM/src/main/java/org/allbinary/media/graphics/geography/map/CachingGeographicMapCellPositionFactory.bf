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

    public class CachingGeographicMapCellPositionFactory : BasicGeographicMapCellPositionFactory
    {
    

        public this(BasicGeographicMap geographicMapInterface) : base(geographicMapInterface)
        {
        
        }
    

        public override GeographicMapCellPosition createInstance(int32 i_column, int32 i_row, int32 width, int32 height)
        {
        ABHashtable hashtable = GeographicMapCellPositionFactory.getHashtable();
        String cellPositionKey = CellPosition.toStringColRow(i_column, i_row);
        Object cellPositionCanBeNull = hashtable.get(cellPositionKey);
        if (cellPositionCanBeNull == null)
        {
            cellPositionCanBeNull = this.geographicMapCellPositionFactoryInterface.getInstance(this.geographicMapInterface, i_column, i_row, this.getColumns(), this.getRows(), width, height);
            this.geographicMapCellPositionArray[i_row][i_column] = ((GeographicMapCellPosition)(Object)(cellPositionCanBeNull));
            hashtable.put(cellPositionKey, cellPositionCanBeNull);
        }
        return ((GeographicMapCellPosition)(Object)(cellPositionCanBeNull));
        }
    }
}

