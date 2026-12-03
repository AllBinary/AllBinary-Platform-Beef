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

    public class BasicGeographicMapCellPositionFactory
    {
        public LogUtil logUtil;
        public GeographicMapCellPosition[][] geographicMapCellPositionArray;
        public BasicGeographicMap geographicMapInterface;
        public GeographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface;
        public int32 columns;
        public int32 rows;
        public AllBinaryTiledLayer tiledLayer;

        public void jfields_BasicGeographicMapCellPositionFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(BasicGeographicMap geographicMapInterface)
        {
            this.jfields_BasicGeographicMapCellPositionFactory();
        this.geographicMapInterface = geographicMapInterface;
        this.geographicMapCellPositionFactoryInterface = this.geographicMapInterface.getGeographicMapCellPositionFactoryInterface();
        this.tiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        this.columns = this.tiledLayer.getColumns();
        this.rows = this.tiledLayer.getRows();
        this.geographicMapCellPositionArray = JR.newArray2<GeographicMapCellPosition>(this.rows, this.columns);
        this.init();
        }
    

        public void init()
        {
        AllBinaryTiledLayer tiledLayer = this.tiledLayer;
        int32 columns = this.getColumns();
        int32 rows = this.getRows();
        int32 width = tiledLayer.getCellWidth();
        int32 height = tiledLayer.getCellHeight();
        for (int32 column = 0; column < columns; column++)
        {
            for (int32 row = 0; row < rows; row++)
            {
                this.createInstance(column, row, width, height);
            }
        }
        }
    

        public virtual void visit(GeographicMapCellPositionFactoryInitVisitorInterface geographicMapCelPositionFactoryInitVisitorInterface)
        {
        AllBinaryTiledLayer tiledLayer = this.tiledLayer;
        int32 columns = this.getColumns();
        int32 rows = this.getRows();
        {
            GeographicMapCellPosition cellPosition = null;
            for (int32 column = 0; column < columns; column++)
            {
                for (int32 row = 0; row < rows; row++)
                {
                    cellPosition = this.getAt(column, row);
                    geographicMapCelPositionFactoryInitVisitorInterface.visit(tiledLayer, cellPosition);
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonSeps commonSeps = CommonSeps.getInstance();
            this.logUtil.put(JR.toString(new StringMaker().append_(commonSeps.BRACKET_OPEN).appendint(rows).append_(commonSeps.BRACKET_CLOSE).append_(commonSeps.BRACKET_OPEN).appendint(columns).append_(commonSeps.BRACKET_CLOSE)), this, "visit", e);
            { JR.Throw(e); return; }
        }
        }
    

        public virtual GeographicMapCellPosition getAt(int32 i_column, int32 i_row)
        {
        return this.geographicMapCellPositionArray[i_row][i_column];
        }
    

        public virtual GeographicMapCellPosition getInstance(GeographicMapCellPosition anotherMapGeographicMapCellPosition)
        {
        return this.getAt(anotherMapGeographicMapCellPosition.getColumn(), anotherMapGeographicMapCellPosition.getRow());
        }
    

        public virtual GeographicMapCellPosition createInstance(int32 i_column, int32 i_row, int32 width, int32 height)
        {
        Object cellPositionCanBeNull = this.geographicMapCellPositionArray[i_row][i_column];
        if (cellPositionCanBeNull == null)
        {
            cellPositionCanBeNull = this.geographicMapCellPositionFactoryInterface.getInstance(this.geographicMapInterface, i_column, i_row, this.columns, this.rows, width, height);
            this.geographicMapCellPositionArray[i_row][i_column] = ((GeographicMapCellPosition)(Object)(cellPositionCanBeNull));
        }
        return ((GeographicMapCellPosition)(Object)(cellPositionCanBeNull));
        }
    

        public virtual int32 getColumns()
        {
        return this.columns;
        }
    

        public virtual int32 getRows()
        {
        return this.rows;
        }
    }
}

