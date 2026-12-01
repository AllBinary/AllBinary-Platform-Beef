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

    public class MathData
    {
        public String EQUALS;
        public String PLUS;
        public String GREATER_THAN;
        public String MINUS;
        public String DIVIDE;
        public String MULTIPLY;
        public static MathData instance;

        static this()
        {
            MathData.instance = new MathData();
        }

        public void jfields_MathData()
        {
            this.PLUS = "+";
            this.GREATER_THAN = ">";
        }
    

        public static MathData getInstance()
        {
        return MathData.instance;
        }
    

        public this()
        {
            this.jfields_MathData();
        CommonSeps commonSeps = CommonSeps.getInstance();
        this.EQUALS = commonSeps.EQUALS;
        this.MINUS = commonSeps.DASH;
        this.DIVIDE = commonSeps.FORWARD_SLASH;
        this.MULTIPLY = CommonPhoneStrings.getInstance().STAR;
        }
    }
}

