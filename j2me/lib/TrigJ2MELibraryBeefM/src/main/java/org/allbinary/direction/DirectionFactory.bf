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

    public class DirectionFactory
    {
        public String NAME;
        public Direction LEFT;
        public Direction RIGHT;
        public Direction DOWN;
        public Direction UP;
        public Direction UP_LEFT;
        public Direction UP_RIGHT;
        public Direction DOWN_LEFT;
        public Direction DOWN_RIGHT;
        public Direction NOT_BORDERED_WITH;
        public Direction NO_DIRECTION;
        public Direction TOP;
        public Direction BOTTOM;
        public Direction ALL_DIRECTION;
        public static DirectionFactory instance;

        static this()
        {
            DirectionFactory.instance = new DirectionFactory();
        }

        public void jfields_DirectionFactory()
        {
            this.NAME = "DIRECTION";
            this.LEFT = new Direction(CommonPhoneStrings.getInstance().LEFT, "WEST", 0, 1);
            this.RIGHT = new Direction(CommonPhoneStrings.getInstance().RIGHT, "EAST", 1, 0);
            this.DOWN = new Direction(CommonPhoneStrings.getInstance().DOWN, "SOUTH", 2, 0);
            this.UP = new Direction(CommonPhoneStrings.getInstance().UP, "NORTH", 3, 0);
            this.NOT_BORDERED_WITH = new Direction("NOT_BORDERED_WITH", "NOT_BORDERED_WITH", 8, 0);
            this.NO_DIRECTION = new Direction("NO_DIRECTION", "NO_DIRECTION", 9, 0);
            this.TOP = new Direction("TOP", "TOP", 10, 0);
            this.BOTTOM = new Direction("BOTTOM", "BOTTOM", 11, 0);
            this.ALL_DIRECTION = new Direction("ALL_DIRECTION", "ALL_DIRECTION", 12, 0);
        }
    

        public static DirectionFactory getInstance()
        {
        return DirectionFactory.instance;
        }
    

        public this()
        {
            this.jfields_DirectionFactory();
        StringMaker stringBuffer = new StringMaker();
        CommonSeps commonSeps = CommonSeps.getInstance();
        this.UP_LEFT = new Direction("UP LEFT", JR.toString(stringBuffer.append_(this.UP.getOtherName()).append_(commonSeps.SPACE).append_(this.LEFT.getOtherName())), 4, 0);
        stringBuffer.delete_(0, stringBuffer.length());
        this.UP_RIGHT = new Direction("UP RIGHT", JR.toString(stringBuffer.append_(this.UP.getOtherName()).append_(commonSeps.SPACE).append_(this.RIGHT.getOtherName())), 5, 0);
        stringBuffer.delete_(0, stringBuffer.length());
        this.DOWN_LEFT = new Direction("DOWN LEFT", JR.toString(stringBuffer.append_(this.DOWN.getOtherName()).append_(commonSeps.SPACE).append_(this.LEFT.getOtherName())), 6, 0);
        stringBuffer.delete_(0, stringBuffer.length());
        this.DOWN_RIGHT = new Direction("DOWN RIGHT", JR.toString(stringBuffer.append_(this.DOWN.getOtherName()).append_(commonSeps.SPACE).append_(this.RIGHT.getOtherName())), 7, 0);
        }
    }
}

