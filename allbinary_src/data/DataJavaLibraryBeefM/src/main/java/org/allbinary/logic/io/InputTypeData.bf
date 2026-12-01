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

    public class InputTypeData
    {
        public String NAME;
        public static InputTypeData instance;

        static this()
        {
            InputTypeData.instance = new InputTypeData();
        }

        public void jfields_InputTypeData()
        {
            this.NAME = "INPUT_TYPE_NAME";
        }
    

        public static InputTypeData getInstance()
        {
        return InputTypeData.instance;
        }
    

        public this()
        {
            this.jfields_InputTypeData();
        }
    }
}

