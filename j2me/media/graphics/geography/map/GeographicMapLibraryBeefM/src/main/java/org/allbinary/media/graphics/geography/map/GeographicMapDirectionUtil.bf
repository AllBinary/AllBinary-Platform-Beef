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

    public class GeographicMapDirectionUtil
    {
        public String MESSAGE;
        public String ERROR;
        public String EQUAL;
        public static GeographicMapDirectionUtil instance;

        static this()
        {
            GeographicMapDirectionUtil.instance = new GeographicMapDirectionUtil();
        }

        public void jfields_GeographicMapDirectionUtil()
        {
            this.MESSAGE = "Cell Position should have been cached!!!";
            this.ERROR = "Error: ";
            this.EQUAL = " == ";
        }
    

        public static GeographicMapDirectionUtil getInstance()
        {
        return GeographicMapDirectionUtil.instance;
        }
    

        public this()
        {
            this.jfields_GeographicMapDirectionUtil();
        }
    

        public virtual Direction getDirectionFromCellPositionToAdjacentCellPosition(GeographicMapCellPosition fromGeographicMapCellPosition, GeographicMapCellPosition toGeographicMapCellPosition)
        {
        int32 fromColumn = fromGeographicMapCellPosition.getColumn();
        int32 fromRow = fromGeographicMapCellPosition.getRow();
        int32 goColumn = toGeographicMapCellPosition.getColumn();
        int32 goRow = toGeographicMapCellPosition.getRow();
        DirectionFactory directionFactory = DirectionFactory.getInstance();
        if ((fromColumn - 1) == goColumn)
        {
            return directionFactory.LEFT;
        }
        else if ((fromColumn + 1) == goColumn)
        {
            return directionFactory.RIGHT;
        }
        else if ((fromRow - 1) == goRow)
        {
            return directionFactory.UP;
        }
        else if ((fromRow + 1) == goRow)
        {
            return directionFactory.DOWN;
        }
        else if (JR.same(fromGeographicMapCellPosition, toGeographicMapCellPosition))
        {
            return directionFactory.NO_DIRECTION;
        }
        else if ((fromRow == goRow) && (fromColumn == goColumn))
        {
            { JR.Throw(new JException(this.MESSAGE)); return default; }
        }
        return directionFactory.NOT_BORDERED_WITH;
        }
    

        public virtual Direction getEightDirectionFromCellPositionToAdjacentCellPosition(GeographicMapCellPosition fromGeographicMapCellPosition, GeographicMapCellPosition toGeographicMapCellPosition)
        {
        int32 fromColumn = fromGeographicMapCellPosition.getColumn();
        int32 fromRow = fromGeographicMapCellPosition.getRow();
        int32 goColumn = toGeographicMapCellPosition.getColumn();
        int32 goRow = toGeographicMapCellPosition.getRow();
        DirectionFactory directionFactory = DirectionFactory.getInstance();
        if (fromRow == goRow)
        {
            if ((fromColumn - 1) == goColumn)
            {
                return directionFactory.LEFT;
            }
            else if ((fromColumn + 1) == goColumn)
            {
                return directionFactory.RIGHT;
            }
        }
        else if ((fromRow - 1) == goRow)
        {
            if (fromColumn == goColumn)
            {
                return directionFactory.UP;
            }
            if ((fromColumn - 1) == goColumn)
            {
                return directionFactory.UP_LEFT;
            }
            else if ((fromColumn + 1) == goColumn)
            {
                return directionFactory.UP_RIGHT;
            }
        }
        else if ((fromRow + 1) == goRow)
        {
            if (fromColumn == goColumn)
            {
                return directionFactory.DOWN;
            }
            if ((fromColumn - 1) == goColumn)
            {
                return directionFactory.DOWN_LEFT;
            }
            else if ((fromColumn + 1) == goColumn)
            {
                return directionFactory.DOWN_RIGHT;
            }
        }
        else if (JR.same(fromGeographicMapCellPosition, toGeographicMapCellPosition))
        {
            return directionFactory.NO_DIRECTION;
        }
        else if ((fromRow == goRow) && (fromColumn == goColumn))
        {
            { JR.Throw(new JException(this.MESSAGE)); return default; }
        }
        return directionFactory.NOT_BORDERED_WITH;
        }
    

        public virtual Direction getDirectionFromCellPositionToCellPosition(GeographicMapCellPosition fromGeographicMapCellPosition, GeographicMapCellPosition toGeographicMapCellPosition)
        {
        int32 fromColumn = fromGeographicMapCellPosition.getColumn();
        int32 fromRow = fromGeographicMapCellPosition.getRow();
        int32 goColumn = toGeographicMapCellPosition.getColumn();
        int32 goRow = toGeographicMapCellPosition.getRow();
        DirectionFactory directionFactory = DirectionFactory.getInstance();
        if (fromColumn > goColumn)
        {
            return directionFactory.LEFT;
        }
        else if (fromColumn < goColumn)
        {
            return directionFactory.RIGHT;
        }
        else if (fromRow > goRow)
        {
            return directionFactory.UP;
        }
        else if (fromRow < goRow)
        {
            return directionFactory.DOWN;
        }
        StringMaker stringMaker = new StringMaker();
        String string_ = JR.toString(stringMaker.append_(CellPosition.toStringCellPosition(fromGeographicMapCellPosition)).append_(" == ").append_(CellPosition.toStringCellPosition(toGeographicMapCellPosition)));
        stringMaker.delete_(0, stringMaker.length());
        { JR.Throw(new JException(JR.toString(stringMaker.append_("Error: ").append_(string_)))); return default; }
        }
    

        public virtual Direction getEightDirectionFromCellPositionToCellPosition(GeographicMapCellPosition fromGeographicMapCellPosition, GeographicMapCellPosition toGeographicMapCellPosition)
        {
        int32 fromColumn = fromGeographicMapCellPosition.getColumn();
        int32 fromRow = fromGeographicMapCellPosition.getRow();
        int32 goColumn = toGeographicMapCellPosition.getColumn();
        int32 goRow = toGeographicMapCellPosition.getRow();
        DirectionFactory directionFactory = DirectionFactory.getInstance();
        if (JR.same(fromGeographicMapCellPosition, toGeographicMapCellPosition))
        {
            return directionFactory.NO_DIRECTION;
        }
        else if (fromRow == goRow)
        {
            if (fromColumn > goColumn)
            {
                return directionFactory.LEFT;
            }
            else if (fromColumn < goColumn)
            {
                return directionFactory.RIGHT;
            }
        }
        else if (fromRow > goRow)
        {
            if (fromColumn > goColumn)
            {
                return directionFactory.UP_LEFT;
            }
            else if (fromColumn < goColumn)
            {
                return directionFactory.UP_RIGHT;
            }
            else if (fromColumn == goColumn)
            {
                return directionFactory.UP;
            }
        }
        else if (fromRow < goRow)
        {
            if (fromColumn > goColumn)
            {
                return directionFactory.DOWN_LEFT;
            }
            else if (fromColumn < goColumn)
            {
                return directionFactory.DOWN_RIGHT;
            }
            else if (fromColumn == goColumn)
            {
                return directionFactory.DOWN;
            }
        }
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.ERROR);
        stringBuffer.append_(CellPosition.toStringCellPosition(fromGeographicMapCellPosition));
        stringBuffer.append_(this.EQUAL);
        stringBuffer.append_(CellPosition.toStringCellPosition(toGeographicMapCellPosition));
        { JR.Throw(new JException(JR.toString(stringBuffer))); return default; }
        }
    }
}

