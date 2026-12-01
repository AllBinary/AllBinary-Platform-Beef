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

    public class Direction
    {
        public String name;
        public String otherName;
        public int32 value;
        public int32 frameFactor;
        public static Direction[] directionArray;

        static this()
        {
            Direction.directionArray = new Direction[13];
        }
    

        public this(String name, String otherName, int32 value, int32 frameFactor)
        {
        this.name = name;
        this.otherName = otherName;
        this.value = value;
        this.frameFactor = frameFactor;
        Direction.directionArray[value] = this;
        }
    

        public static Direction getInstance(int32 direction)
        {
        return Direction.directionArray[direction];
        }
    

        public virtual int32 getValue()
        {
        return this.value;
        }
    

        public virtual int32 getFrameFactor()
        {
        return this.frameFactor;
        }
    

        public virtual String getOtherName()
        {
        return this.otherName;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("Direction: ");
        stringBuffer.append_(this.getName());
        stringBuffer.append_(" Or: ");
        stringBuffer.append_(this.getOtherName());
        stringBuffer.append_(" Value: ");
        stringBuffer.appendint(this.value);
        return JR.toString(stringBuffer);
        }
    }
}

