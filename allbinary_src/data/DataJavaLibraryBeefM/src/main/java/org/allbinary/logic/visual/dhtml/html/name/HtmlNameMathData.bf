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

    public class HtmlNameMathData
    {
        public String EQUALS;
        public String PLUS;
        public String MINUS;
        public String DIVIDE;
        public String MULTIPLY;
        public static HtmlNameMathData instance;

        static this()
        {
            HtmlNameMathData.instance = new HtmlNameMathData();
        }

        public void jfields_HtmlNameMathData()
        {
            this.EQUALS = "_EQUALS_";
            this.PLUS = "_PLUS_";
            this.MINUS = "_MINUS_";
            this.DIVIDE = "_DIVIDE_";
            this.MULTIPLY = "_MULTIPLY_";
        }
    

        public static HtmlNameMathData getInstance()
        {
        return HtmlNameMathData.instance;
        }
    

        public this()
        {
            this.jfields_HtmlNameMathData();
        }
    }
}

