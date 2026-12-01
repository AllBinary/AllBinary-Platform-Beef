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

    public class CommonPhoneStrings
    {
        public String UP;
        public String DOWN;
        public String LEFT;
        public String RIGHT;
        public String ZERO;
        public String ONE;
        public String TWO;
        public String THREE;
        public String FOUR;
        public String FIVE;
        public String SIX;
        public String SEVEN;
        public String EIGHT;
        public String NINE;
        public String POUND;
        public String STAR;
        public String FIRE;
        public static CommonPhoneStrings instance;

        static this()
        {
            CommonPhoneStrings.instance = new CommonPhoneStrings();
        }

        public this()
        {
            this.jfields_CommonPhoneStrings();
        }

        public void jfields_CommonPhoneStrings()
        {
            this.UP = "UP";
            this.DOWN = "DOWN";
            this.LEFT = "LEFT";
            this.RIGHT = "RIGHT";
            this.ZERO = "0";
            this.ONE = "1";
            this.TWO = "2";
            this.THREE = "3";
            this.FOUR = "4";
            this.FIVE = "5";
            this.SIX = "6";
            this.SEVEN = "7";
            this.EIGHT = "8";
            this.NINE = "9";
            this.POUND = "#";
            this.STAR = "*";
            this.FIRE = "FIRE";
        }
    

        public static CommonPhoneStrings getInstance()
        {
        return CommonPhoneStrings.instance;
        }
    }
}

