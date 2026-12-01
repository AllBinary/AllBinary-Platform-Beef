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

    public class CellPosition : V
    {
        public int32 id;
        public int32 column;
        public int32 row;
    

        public this(int32 column, int32 row, int32 columns, int32 rows)
        {
        this.column = column;
        this.row = row;
        this.id = (row * columns) + column;
        }
    

        public virtual int32 getColumn()
        {
        return this.column;
        }
    

        public virtual int32 getRow()
        {
        return this.row;
        }
    

        public override String toString()
        {
        return CellPosition.toStringColRow(this.getColumn(), this.getRow());
        }
    

        public static String toStringCellPosition(CellPosition basicGeographicMapCellPosition)
        {
        return CellPosition.toStringColRow(basicGeographicMapCellPosition.getColumn(), basicGeographicMapCellPosition.getRow());
        }
    

        public static String toStringColRow(int32 i_column, int32 i_row)
        {
        StringMaker stringBuffer = new StringMaker();
        CommonSeps commonSeps = CommonSeps.getInstance();
        stringBuffer.append_(commonSeps.PARENTHESIS_OPEN);
        stringBuffer.appendint(i_column);
        stringBuffer.append_(commonSeps.COMMA);
        stringBuffer.appendint(i_row);
        stringBuffer.append_(commonSeps.PARENTHESIS_CLOSE);
        return JR.toString(stringBuffer);
        }
    

        public override int32 getId()
        {
        return this.id;
        }
    }
}

