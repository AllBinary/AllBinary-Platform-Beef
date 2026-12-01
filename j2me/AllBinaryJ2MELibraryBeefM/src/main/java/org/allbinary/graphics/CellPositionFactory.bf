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

    public class CellPositionFactory
    {
        public LogUtil logUtil;
        public CellPosition NONE;
        public CellPosition[][] cellPositionArray;
        public int32 columns;
        public int32 rows;
        public static CellPositionFactory SINGLETON;

        static this()
        {
            CellPositionFactory.SINGLETON = new CellPositionFactory();
        }

        public void jfields_CellPositionFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.NONE = new CellPosition(-1, -1, -1, -1);
            this.cellPositionArray = JR.newArray2<CellPosition>(0, 0);
        }
    

        public static CellPositionFactory getInstance()
        {
        return CellPositionFactory.SINGLETON;
        }
    

        public this()
        {
            this.jfields_CellPositionFactory();
        }
    

        public virtual void init(int32 columns, int32 rows)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("Init: columns: ");
        stringBuffer.appendint(columns);
        stringBuffer.append_(" rows: ");
        stringBuffer.appendint(rows);
        this.logUtil.putF(JR.toString(stringBuffer), this, commonStrings.INIT);
        this.cellPositionArray = JR.newArray2<CellPosition>(columns, rows);
        this.columns = columns;
        this.rows = rows;
        for (int32 column = 0; column < columns; column++)
        {
            for (int32 row = 0; row < rows; row++)
            {
                this.createInstance(column, row);
            }
        }
        }
    

        public virtual CellPosition getInstanceColRow(int32 i_column, int32 i_row)
        {
        {
            return this.cellPositionArray[i_column][i_row];
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(JR.toString(new StringMaker().append_("columns: ").appendint(this.getColumns()).append_(" rows: ").appendint(this.getRows()).append_(" col: ").appendint(i_column).append_(" row: ").appendint(i_row)), this, commonStrings.GET_INSTANCE, e);
            return this.NONE;
        }
        }
    

        public virtual CellPosition createInstance(int32 i_column, int32 i_row)
        {
        CellPosition cellPositionCanBeNull = this.cellPositionArray[i_column][i_row];
        if (cellPositionCanBeNull == null)
        {
            cellPositionCanBeNull = new CellPosition(i_column, i_row, this.columns, this.rows);
            this.cellPositionArray[i_column][i_row] = cellPositionCanBeNull;
        }
        return cellPositionCanBeNull;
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

