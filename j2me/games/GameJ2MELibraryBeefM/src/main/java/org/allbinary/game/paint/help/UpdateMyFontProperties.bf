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

    public class UpdateMyFontProperties
    {
        public String[] actionStringArray;
        public int32[] keymappingBeginWidthArray;
        public int32[] actionStringDeltaXArray;
        public int32[][] inputDeltaXArray;
        public String[][] sepArray;
        public int32[][] sepWidthArray;
        public int32 charHeight;

        public this()
        {
            this.jfields_UpdateMyFontProperties();
        }

        public void jfields_UpdateMyFontProperties()
        {
            this.actionStringArray = StringUtil.getInstance().getArrayInstance();
            this.keymappingBeginWidthArray = NullUtil.getInstance().NULL_INT_ARRAY;
            this.actionStringDeltaXArray = NullUtil.getInstance().NULL_INT_ARRAY;
            this.inputDeltaXArray = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY;
            this.sepArray = StringUtil.getInstance().ONE_EMPTY_STRING_ARRAY_OF_ARRAYS;
            this.sepWidthArray = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY;
        }
    }
}

