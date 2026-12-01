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

    public class ColorDelta : CacheableInterface
    {
        public int32 rgb1;
        public int32 rgb2;
        public Object key;
    

        public this(int32 rgb1, int32 rgb2)
        {
        this.setRgb1(rgb1);
        this.setRgb2(rgb2);
        this.key = ColorDelta.getKey(rgb1, rgb2);
        }
    

        public virtual Object getKey()
        {
        return this.key;
        }
    

        public static Object getKey(int32 rgb1, int32 rgb2)
        {
        return JR.toString(new StringMaker().append_(JInteger.toString(rgb1)).append_(CommonSeps.getInstance().UNDERSCORE).append_(JInteger.toString(rgb2)));
        }
    

        public virtual int32 getRgb1()
        {
        return this.rgb1;
        }
    

        public virtual void setRgb1(int32 rgb1)
        {
        this.rgb1 = rgb1;
        }
    

        public virtual int32 getRgb2()
        {
        return this.rgb2;
        }
    

        public virtual void setRgb2(int32 rgb2)
        {
        this.rgb2 = rgb2;
        }
    

        public override String toString()
        {
        return JR.toString(new StringMaker().append_("ColorDelta: ").append_(StringUtil.getInstance().toString(this.getKey())).append_(" RGB1: ").appendint(this.getRgb1()).append_(" RGB2: ").appendint(this.getRgb2()));
        }
    }
}

