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

    public class TouchButtonLocationHelper
    {
        public int32 totalColumns;
        public int32 totalRows;
        public int32 columnsRemainder;
        public int32 rowsRemainder;
        public int32 columnsRemainderHalf;
        public int32 rowsRemainderHalf;
    

        public this()
        {
        int32 buttonSize = CommonButtons.getInstance().STANDARD_BUTTON_SIZE;
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        this.totalColumns = JMath.round((((float)(displayInfo.getLastWidth()))) / buttonSize);
        this.totalRows = JMath.round((((float)(displayInfo.getLastHeight()))) / buttonSize);
        this.columnsRemainder = displayInfo.getLastWidth() % buttonSize;
        this.columnsRemainderHalf = (this.columnsRemainder >> 1);
        this.rowsRemainder = displayInfo.getLastHeight() % buttonSize;
        this.rowsRemainderHalf = (this.rowsRemainder >> 1);
        }
    

        public virtual int32 getTotalColumns()
        {
        return this.totalColumns;
        }
    

        public virtual int32 getTotalRows()
        {
        return this.totalRows;
        }
    

        public virtual int32 getColumnsRemainder()
        {
        return this.columnsRemainder;
        }
    

        public virtual int32 getRowsRemainder()
        {
        return this.rowsRemainder;
        }
    

        public virtual int32 getColumnsRemainderHalf()
        {
        return this.columnsRemainderHalf;
        }
    

        public virtual int32 getRowsRemainderHalf()
        {
        return this.rowsRemainderHalf;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("totalColumns: ");
        stringBuffer.appendint(this.totalColumns);
        stringBuffer.append_(" totalRows: ");
        stringBuffer.appendint(this.totalRows);
        stringBuffer.append_(" columnsRemainder: ");
        stringBuffer.appendint(this.columnsRemainder);
        stringBuffer.append_(" rowsRemainder: ");
        stringBuffer.appendint(this.rowsRemainder);
        stringBuffer.append_(" columnsRemainderHalf: ");
        stringBuffer.appendint(this.columnsRemainderHalf);
        stringBuffer.append_(" rowsRemainderHalf: ");
        stringBuffer.appendint(this.rowsRemainderHalf);
        return JR.toString(stringBuffer);
        }
    }
}

