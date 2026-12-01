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

    public class ItemColorFactory
    {
        public int32 INVERT_PAINT;
        public int32 PAINT;
        public int32 TEXT_FIELD_NO_FOCUS;
        public static ItemColorFactory instance;

        static this()
        {
            ItemColorFactory.instance = new ItemColorFactory();
        }

        public this()
        {
            this.jfields_ItemColorFactory();
        }

        public void jfields_ItemColorFactory()
        {
            this.INVERT_PAINT = (int32)0xFF000000;
            this.PAINT = (int32)0xFFe07718;
            this.TEXT_FIELD_NO_FOCUS = 0x7F7F7F;
        }
    

        public static ItemColorFactory getInstance()
        {
        return ItemColorFactory.instance;
        }
    }
}

