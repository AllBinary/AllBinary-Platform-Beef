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

    public class SmallBasicColorCacheFactory
    {
        public int32 SIZE;
        public int32[] INDEX_TO_COLOR;
        public BasicColor[] BASIC_COLOR_ARRAY;
        public int32 colorIndex;
        public static SmallBasicColorCacheFactory instance;

        static this()
        {
            SmallBasicColorCacheFactory.instance = new SmallBasicColorCacheFactory();
        }

        public void jfields_SmallBasicColorCacheFactory()
        {
            this.SIZE = 255;
            this.INDEX_TO_COLOR = new int32[this.SIZE];
            this.BASIC_COLOR_ARRAY = new BasicColor[this.SIZE];
            this.colorIndex = 0;
        }
    

        public static SmallBasicColorCacheFactory getInstance()
        {
        return SmallBasicColorCacheFactory.instance;
        }
    

        public this()
        {
            this.jfields_SmallBasicColorCacheFactory();
        }
    

        public virtual void add(BasicColor basicDefaultColor)
        {
        this.BASIC_COLOR_ARRAY[this.colorIndex] = basicDefaultColor;
        this.INDEX_TO_COLOR[this.colorIndex] = basicDefaultColor.intValue();
        this.colorIndex++;
        }
    

        public virtual BasicColor getAndOrCreate(int32 colorAsInt)
        {
        BasicColor basicColor = null;
        for (int32 index = 0; index < this.SIZE; index++)
        {
            if (this.INDEX_TO_COLOR[index] == colorAsInt)
            {
                return this.BASIC_COLOR_ARRAY[index];
            }
        }
        int32 ALPHA_MASK = (int32)0xFF000000;
        basicColor = BasicColorFactory.getInstance().createInstanceAN(colorAsInt & ALPHA_MASK, colorAsInt & 0x00FFFFFF, StringUtil.getInstance().EMPTY_STRING);
        this.add(basicColor);
        return basicColor;
        }
    }
}

