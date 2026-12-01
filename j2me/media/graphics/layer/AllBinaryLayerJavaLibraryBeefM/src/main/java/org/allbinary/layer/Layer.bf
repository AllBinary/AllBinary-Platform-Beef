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

    public class Layer
    {
        public LogUtil logUtil;
        public int32 x;
        public int32 y;
        public int32 z;
        public int32 width;
        public int32 height;
        public bool visible;
        public static Object ID;

        static this()
        {
            Layer.ID = SmallIntegerSingletonFactory.getInstance().getAt(0);
        }

        public void jfields_Layer()
        {
            this.logUtil = LogUtil.getInstance();
            this.z = 3;
            this.visible = true;
        }
    

        public this(int32 width, int32 height)
        {
            this.jfields_Layer();
        this.setLayerWidth(width);
        this.setLayerHeight(height);
        }
    

        public virtual void setPosition(int32 x, int32 y, int32 z)
        {
        this.x = x;
        this.y = y;
        this.z = z;
        }
    

        public virtual void moveDXY(int32 dx, int32 dy)
        {
        this.x += dx;
        this.y += dy;
        }
    

        public virtual void moveDXYZ(int32 dx, int32 dy, int32 dz)
        {
        this.x += dx;
        this.y += dy;
        this.z += dz;
        }
    

        public virtual int32 getXP()
        {
        return this.x;
        }
    

        public virtual int32 getYP()
        {
        return this.y;
        }
    

        public virtual int32 getZP()
        {
        return this.z;
        }
    

        public virtual int32 getWidth()
        {
        return this.width;
        }
    

        public virtual int32 getHeight()
        {
        return this.height;
        }
    

        public virtual int64 getDepth()
        {
        return 0;
        }
    

        public virtual void setVisible(bool visible)
        {
        this.visible = visible;
        }
    

        public virtual bool isVisible()
        {
        return this.visible;
        }
    

        public virtual void paint(Graphics graphics)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        CanvasStrings canvasStrings = CanvasStrings.getInstance();
        this.logUtil.putF(commonStrings.NOT_IMPLEMENTED, this, canvasStrings.PAINT);
        }
    

        public virtual void setLayerWidth(int32 width)
        {
        if (width < 0)
        {
            { JR.Throw(new JIllegalArgumentException()); return; }
        }
        this.width = width;
        }
    

        public virtual void setLayerHeight(int32 height)
        {
        if (height < 0)
        {
            { JR.Throw(new JIllegalArgumentException()); return; }
        }
        this.height = height;
        }
    

        public virtual void toStringAppend(StringMaker stringBuffer)
        {
        }
    }
}

