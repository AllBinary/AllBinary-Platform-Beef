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

    public class AllBinaryLayer : Layer, LayerInterface
    {
        public ViewPositionEvent viewPositionEvent;
        public int32 halfWidth;
        public int32 halfHeight;
        public String name;
        public ViewPositionBase viewPosition;
        public static AllBinaryLayer NULL_ALLBINARY_LAYER;
        public const String TYPE = "Type: ";

        static this()
        {
            AllBinaryLayer.NULL_ALLBINARY_LAYER = new AllBinaryLayer(StringUtil.getInstance().EMPTY_STRING, RectangleFactory.SINGLETON, ViewPositionBase.NULL_VIEW_POSITION);
        }

        public void jfields_AllBinaryLayer()
        {
            this.viewPositionEvent = new ViewPositionEvent(this);
            this.viewPosition = ViewPositionBase.NULL_VIEW_POSITION;
        }
    

        public this(String name, Rectangle rectangle, ViewPositionBase viewPosition) : base(rectangle.getWidth(), rectangle.getHeight())
        {
            this.jfields_AllBinaryLayer();
        
        String localName = null;
        localName = JR.toString(new StringMaker().append_(name).append_(CommonSeps.getInstance().COLON).append_(JInteger.toHexString(TsUtil.getInstance().hashCode(this))));
        this.name = localName;
        GPoint point = rectangle.getPoint();
        this.setPosition(point.getX(), point.getY(), point.getZ());
        this.setHalfWidth((this.getWidth() >> 1));
        this.setHalfHeight((this.getHeight() >> 1));
        this.viewPosition = viewPosition;
        this.viewPosition.setAllbinaryLayer(this);
        }
    

        public override void setPosition(int32 x, int32 y, int32 z)
        {
        base.setPosition(x, y, z);
        }
    

        public override void moveDXYZ(int32 dx, int32 dy, int32 dz)
        {
        base.moveDXYZ(dx, dy, dz);
        }
    

        public override int32 getXP()
        {
        return base.getXP();
        }
    

        public override int32 getYP()
        {
        return base.getYP();
        }
    

        public override int32 getZP()
        {
        return base.getZP();
        }
    

        public override int32 getWidth()
        {
        return base.getWidth();
        }
    

        public override int32 getHeight()
        {
        return base.getHeight();
        }
    

        public override void setVisible(bool visible)
        {
        base.setVisible(visible);
        }
    

        public override bool isVisible()
        {
        return base.isVisible();
        }
    

        public override void paint(Graphics graphics)
        {
        base.paint(graphics);
        }
    

        public virtual void onChangeEvent(ViewPositionEvent layerManagerEvent)
        {
        }
    

        public virtual void paintThreed(Graphics graphics)
        {
        }
    

        public virtual int32 getX2()
        {
        return this.getXP() + this.getWidth();
        }
    

        public virtual int32 getY2()
        {
        return this.getYP() + this.getHeight();
        }
    

        public virtual int32 getZ2()
        {
        return ((int32)((this.getZP() + this.getDepth())));
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual void setHalfWidth(int32 halfWidth)
        {
        this.halfWidth = halfWidth;
        }
    

        public virtual int32 getHalfWidth()
        {
        return this.halfWidth;
        }
    

        public virtual void setHalfHeight(int32 halfHeight)
        {
        this.halfHeight = halfHeight;
        }
    

        public virtual int32 getHalfHeight()
        {
        return this.halfHeight;
        }
    

        public virtual int32 getHalfDepth()
        {
        return (((int32)(this.getDepth()))) / 2;
        }
    

        public virtual ViewPositionBase getViewPosition()
        {
        return this.viewPosition;
        }
    

        public virtual void setViewPosition(ViewPositionBase viewPosition)
        {
        this.viewPosition = viewPosition;
        }
    

        public virtual Group[] getGroupInterface()
        {
        return BasicGroupFactory.getInstance().NONE_ARRAY;
        }
    

        public virtual bool implmentsTickableInterface()
        {
        return false;
        }
    

        public virtual bool implmentsGameInputInterface()
        {
        return false;
        }
    

        public virtual bool implmentsArtificialIntelligenceCompositeInterface()
        {
        return false;
        }
    

        public virtual bool implmentsCollidableInterface()
        {
        return false;
        }
    

        public virtual bool implementsThreedInterface()
        {
        return OpenGLFeatureUtil.getInstance().isAnyThreed();
        }
    

        public virtual int32 getType()
        {
        return -1;
        }
    

        public virtual int32 getMultiPlayerType()
        {
        return -1;
        }
    

        public override void toStringAppend(StringMaker stringBuffer)
        {
        CommonSeps commonSeps = CommonSeps.getInstance();
        PositionStrings positionStrings = PositionStrings.getInstance();
        CommonLabels commonLabels = CommonLabels.getInstance();
        stringBuffer.append_(this.getName());
        stringBuffer.append_(commonSeps.COLON);
        stringBuffer.append_(AllBinaryLayer.TYPE);
        stringBuffer.appendint(this.getType());
        stringBuffer.append_(commonSeps.SPACE);
        stringBuffer.append_(positionStrings.X_LABEL);
        stringBuffer.appendint(this.getXP());
        stringBuffer.append_(commonSeps.SPACE);
        stringBuffer.append_(positionStrings.Y_LABEL);
        stringBuffer.appendint(this.getYP());
        stringBuffer.append_(commonSeps.SPACE);
        stringBuffer.append_(positionStrings.Z_LABEL);
        stringBuffer.appendint(this.getZP());
        stringBuffer.append_(commonSeps.SPACE);
        stringBuffer.append_(commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(this.getWidth());
        stringBuffer.append_(commonSeps.SPACE);
        stringBuffer.append_(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(this.getHeight());
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        this.toStringAppend(stringBuffer);
        return JR.toString(stringBuffer);
        }
    }
}

