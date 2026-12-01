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

    public class OutputTypeData
    {
        public String NAME;
        public static OutputTypeData instance;

        static this()
        {
            OutputTypeData.instance = new OutputTypeData();
        }

        public void jfields_OutputTypeData()
        {
            this.NAME = "OUTPUT_TYPE_NAME";
        }
    

        public this()
        {
            this.jfields_OutputTypeData();
        }
    

        public static OutputTypeData getInstance()
        {
        return OutputTypeData.instance;
        }
    }
}

