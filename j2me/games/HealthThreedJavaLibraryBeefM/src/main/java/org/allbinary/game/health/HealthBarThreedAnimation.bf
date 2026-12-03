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

    public class HealthBarThreedAnimation : HealthBarAnimation
    {
        public Rectangle rectangle;
        public BasicColorFactory basicColorFactory;
        public Object3dProcessor object3dProcessor;

        public void jfields_HealthBarThreedAnimation()
        {
            this.basicColorFactory = BasicColorFactory.getInstance();
            this.object3dProcessor = Object3dProcessorUtil.getInstance().getInstanceObject3dProcessor();
        }
    

        public this(AllBinaryLayer layerInterface, int32 location) : base(layerInterface, location)
        {
            this.jfields_HealthBarThreedAnimation();
        
        this.basicColor = this.basicColorFactory.GREEN;
        this.colorP = this.basicColor.intValue();
        this.rectangle = new Rectangle(0, 0, 1, 1, this.basicColor);
        this.rectangle.setDoubleSidedEnabled(true);
        this.rectangle.setNormalsEnabled(false);
        this.rectangle.setTexturesEnabled(false);
        }
    

        public void updateColor()
        {
        ColorBufferList colorBufferList = this.rectangle.getVertices().getColor4BufferList();
        int32 size = colorBufferList.size();
        for (int32 index = size; (--index) >= 0; )
        {
            colorBufferList.set(index, this.basicColor);
        }
        }
    

        public void updateSize()
        {
        Number3dBufferList number3dBufferList = this.rectangle.getVertices().getPointsOnFacesNumber3dBufferList();
        int32 width = this.x2;
        int32 height = this.thickness * 2;
        int32 segsH = 1;
        int32 segsW = 1;
        int32 row = 0;
        int32 col = 0;
        float w = width / segsW;
        float h = height / segsH;
        float width5 = width / 2.0f;
        float height5 = height / 2.0f;
        int32 index = 0;
        for (row = 0; row <= segsH; row++)
        {
            for (col = 0; col <= segsW; col++)
            {
                number3dBufferList.set(index++, ((((float)(col))) * w) - width5, ((((float)(row))) * h) - height5, 0.0f);
            }
        }
        }
    

        public override void onHealthChange(int32 newX2)
        {
        base.onHealthChange(newX2);
        this.updateColor();
        this.updateSize();
        }
    

        public override void paintThreedXYZ(Graphics graphics, int32 x, int32 y, int32 z)
        {
        OpenGLESGraphics openGLESGraphics = ((OpenGLESGraphics)(Object)(graphics));
        GL10 gl = openGLESGraphics.getGl10();
        ViewPositionBase viewPosition = this.allbinaryLayer.getViewPosition();
        Number3d positionNumber3d = this.rectangle.getPosition();
        positionNumber3d.x = -(((((float)(viewPosition.getX())))));
        positionNumber3d.z = -(((((float)(viewPosition.getY())))));
        positionNumber3d.y = viewPosition.getZ() + this.allbinaryLayer.getHeight();
        this.object3dProcessor.drawObject(gl, this.rectangle);
        }
    }
}

