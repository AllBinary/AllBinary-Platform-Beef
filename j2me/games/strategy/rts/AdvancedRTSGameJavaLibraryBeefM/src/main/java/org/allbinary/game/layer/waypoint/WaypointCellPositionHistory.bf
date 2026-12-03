// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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

    public class WaypointCellPositionHistory
    {
        public BasicArrayList positionList;
        public BasicArrayList layerList;
        public static WaypointCellPositionHistory SINGLETON;

        static this()
        {
            WaypointCellPositionHistory.SINGLETON = new WaypointCellPositionHistory();
        }

        public this()
        {
            this.jfields_WaypointCellPositionHistory();
        }

        public void jfields_WaypointCellPositionHistory()
        {
            this.positionList = new BasicArrayListD();
            this.layerList = new BasicArrayListD();
        }
    

        public static WaypointCellPositionHistory getInstance()
        {
        return WaypointCellPositionHistory.SINGLETON;
        }
    

        public virtual void add(CellPosition cellPosition, AllBinaryLayer layerInterface)
        {
        this.positionList.add(cellPosition);
        this.layerList.add(layerInterface);
        }
    

        public virtual void addList(BasicArrayList list, AllBinaryLayer layerInterface)
        {
        for (int32 index = list.size() - 1; index >= 0; index--)
        {
            this.add(((CellPosition)(Object)(list.get(index))), layerInterface);
        }
        }
    

        public virtual void remove(CellPosition cellPosition)
        {
        int32 index = this.positionList.indexOf(cellPosition);
        if (index >= 0)
        {
            this.positionList.removeAt(index);
            this.layerList.removeAt(index);
        }
        }
    

        public virtual void removeLayer(AllBinaryLayer layerInterface)
        {
        int32 index = 0;
        while (index != (-1))
        {
            index = this.layerList.indexOf(layerInterface);
            if (index >= 0)
            {
                this.positionList.removeAt(index);
                this.layerList.removeAt(index);
            }
        }
        }
    

        public virtual void clear()
        {
        this.positionList.clear();
        this.layerList.clear();
        }
    

        public virtual bool isCellPositionWithDrop(CellPosition cellPosition)
        {
        return this.positionList.contains(cellPosition);
        }
    

        public virtual bool anyCellPositionWithDrop(BasicArrayList list)
        {
        for (int32 index = list.size() - 1; index >= 0; index--)
        {
            if (this.isCellPositionWithDrop(((CellPosition)(Object)(list.get(index)))))
            {
                return true;
            }
        }
        return false;
        }
    

        public virtual AllBinaryLayer getLayerInterface(CellPosition cellPosition)
        {
        int32 index = this.positionList.indexOf(cellPosition);
        if (index >= 0)
        {
            return ((AllBinaryLayer)(Object)(this.layerList.get(index)));
        }
        else
        {
            return AllBinaryLayer.NULL_ALLBINARY_LAYER;
        }
        }
    }
}

