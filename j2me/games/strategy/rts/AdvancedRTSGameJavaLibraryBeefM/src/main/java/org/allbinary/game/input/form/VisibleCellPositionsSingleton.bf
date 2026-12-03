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

    public class VisibleCellPositionsSingleton : BuildingEventListenerInterface, ScrollMapEventListenerInterface
    {
        public int16[][] stationaryVisibleCellPositions;
        public int16[][] visibleCellPositions;
        public int16[][] currentlyVisibleCellPositions;
        public SimpleTiledLayer ALL_VISIBLE_TILEDLAYER;
        public SimpleTiledLayer simpleTiledLayer;
        public SimpleTiledLayer paintSimpleTiledLayer;
        public int32 currentIndex;
        public static VisibleCellPositionsSingleton instance;

        static this()
        {
            VisibleCellPositionsSingleton.instance = new VisibleCellPositionsSingleton();
        }

        public void jfields_VisibleCellPositionsSingleton()
        {
            this.stationaryVisibleCellPositions = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY;
            this.visibleCellPositions = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY;
            this.currentlyVisibleCellPositions = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY;
            this.ALL_VISIBLE_TILEDLAYER = new SimpleTiledLayer(0, 0, 0, 0);
            this.simpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER;
            this.paintSimpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER;
        }
    

        public static VisibleCellPositionsSingleton getInstance()
        {
        return VisibleCellPositionsSingleton.instance;
        }
    

        public this()
        {
            this.jfields_VisibleCellPositionsSingleton();
        LocalPlayerBuildingEventHandler.getInstance().addListenerInterface(this);
        ScrollMapEventHandler.getInstance().addListenerInterface(this);
        }
    

        public virtual void init(SimpleTiledLayer simpleTiledLayer)
        {
        this.paintSimpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER;
        this.currentIndex = 0;
        int32 rows = simpleTiledLayer.getRows();
        int32 columns = simpleTiledLayer.getColumns();
        this.stationaryVisibleCellPositions = JR.newArray2<int16>(rows, columns);
        this.visibleCellPositions = JR.newArray2<int16>(rows, columns);
        this.currentlyVisibleCellPositions = JR.newArray2<int16>(rows, columns);
        this.setSimpleTiledLayer(simpleTiledLayer);
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void onBuildingEvent(RTSLayerEvent event)
        {
        this.paintSimpleTiledLayer = this.simpleTiledLayer;
        }
    

        public virtual void onMoveEvent(ScrollMapEvent scrollMapEvent)
        {
        this.move(scrollMapEvent.getDx(), scrollMapEvent.getDy());
        }
    

        public virtual void addStationaryCellPositions(BasicArrayList list)
        {
        for (int32 index = list.size() - 1; index >= 0; index--)
        {
            CellPosition cellPosition = ((CellPosition)(Object)(list.get(index)));
            this.stationaryVisibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()]++;
        }
        }
    

        public virtual void removeStationaryCellPositions(BasicArrayList list)
        {
        for (int32 index = list.size() - 1; index >= 0; index--)
        {
            CellPosition cellPosition = ((CellPosition)(Object)(list.get(index)));
            this.stationaryVisibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()]--;
        }
        }
    

        public virtual void update()
        {
        if (this.currentIndex == 0)
        {
            int16[][] temp = this.currentlyVisibleCellPositions;
            this.currentlyVisibleCellPositions = this.visibleCellPositions;
            this.visibleCellPositions = temp;
            for (int32 index = ((int32)this.visibleCellPositions.Count) - 1; index >= 0; index--)
            {
                for (int32 index2 = ((int32)this.visibleCellPositions[0].Count) - 1; index2 >= 0; index2--)
                {
                    this.visibleCellPositions[index][index2] = this.stationaryVisibleCellPositions[index][index2];
                }
            }
        }
        this.currentIndex++;
        if (this.currentIndex > 10)
        {
            this.currentIndex = 0;
        }
        }
    

        public virtual bool shouldProcess()
        {
        if (this.currentIndex == 0)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual void addCellPositions(BasicArrayList list)
        {
        for (int32 index = list.size() - 1; index >= 0; index--)
        {
            CellPosition cellPosition = ((CellPosition)(Object)(list.get(index)));
            this.visibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()]++;
        }
        }
    

        public virtual bool isVisible(CellPosition cellPosition)
        {
        if (this.visibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()] > 0)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual void move(int32 dx, int32 dy)
        {
        this.getSimpleTiledLayer().moveDXY(dx, dy);
        }
    

        public virtual void paint(Graphics graphics)
        {
        this.paintSimpleTiledLayer.paint(graphics, this.currentlyVisibleCellPositions);
        }
    

        public void setSimpleTiledLayer(SimpleTiledLayer simpleTiledLayer)
        {
        this.simpleTiledLayer = simpleTiledLayer;
        }
    

        public virtual SimpleTiledLayer getSimpleTiledLayer()
        {
        return this.simpleTiledLayer;
        }
    }
}

