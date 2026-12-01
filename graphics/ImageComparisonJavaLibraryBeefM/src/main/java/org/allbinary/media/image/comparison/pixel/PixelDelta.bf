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

    public class PixelDelta : CacheableInterface
    {
        public GPoint point;
        public ColorDelta colorDelta;
        public Object key;
    

        public this(GPoint point, ColorDelta colorDelta)
        {
        this.setPoint(point);
        this.setColorDelta(colorDelta);
        this.key = PixelDelta.getKey(this.getPoint(), this.getColorDelta());
        }
    

        public virtual Object getKey()
        {
        return this.key;
        }
    

        public static Object getKey(GPoint point, ColorDelta colorDelta)
        {
        return JR.toString(new StringMaker().appendint(TsUtil.getInstance().hashCode(point)).append_(CommonSeps.getInstance().UNDERSCORE).append_(JR.toString(colorDelta.getKey())));
        }
    

        public virtual GPoint getPoint()
        {
        return this.point;
        }
    

        public virtual void setPoint(GPoint point)
        {
        this.point = point;
        }
    

        public virtual ColorDelta getColorDelta()
        {
        return this.colorDelta;
        }
    

        public virtual void setColorDelta(ColorDelta colorDelta)
        {
        this.colorDelta = colorDelta;
        }
    

        public override String toString()
        {
        return JR.toString(new StringMaker().append_("PixelDelta: Point: ").append_(JR.toString(this.point)).append_(CommonSeps.getInstance().SPACE).append_(JR.toString(this.colorDelta)));
        }
    }
}

