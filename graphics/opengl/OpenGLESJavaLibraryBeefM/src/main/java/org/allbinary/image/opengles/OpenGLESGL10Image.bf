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

    public class OpenGLESGL10Image : OpenGLESImage
    {
        public FloatBuffer textureVertexFloatBuffer;
        public OpenGLESImageDraw realOpenGLESImageDraw;
        public OpenGLESImageDraw openGLESImageDraw;

        public void jfields_OpenGLESGL10Image()
        {
            this.textureVertexFloatBuffer = ByteBuffer.allocateDirect((4 * 4) * 2).order(ByteOrder.nativeOrder()).asFloatBuffer();
            this.realOpenGLESImageDraw = new OpenGLESGL10Image_jAnon1(this);
            this.openGLESImageDraw = OpenGLESImageDraw.getInstance();
        }
    

        public this(Image image, PlatformBitmapBaseFactory bitmapFactory, PlatformTextureBaseFactory textureFactory) : base(image, bitmapFactory, textureFactory)
        {
            this.jfields_OpenGLESGL10Image();
        
        this.initVertices();
        }
    

        public virtual void initVertices()
        {
        this.textureVertexFloatBuffer.put(0.0f);
        this.textureVertexFloatBuffer.put(1.0f);
        this.textureVertexFloatBuffer.put(1.0f);
        this.textureVertexFloatBuffer.put(1.0f);
        this.textureVertexFloatBuffer.put(0.0f);
        this.textureVertexFloatBuffer.put(0.0f);
        this.textureVertexFloatBuffer.put(1.0f);
        this.textureVertexFloatBuffer.put(0.0f);
        this.textureVertexFloatBuffer.rewind();
        }
    

        public override void set(GL gl)
        {
        GL10 gl10 = ((GL10)(Object)(gl));
        if (base.initTexture(gl10))
        {
            this.textureFactory.load(gl10, GL10.JStatic.GL_TEXTURE_2D, 0, this, 0, true);
            gl10.glDisable(GL10.JStatic.GL_TEXTURE_2D);
            this.openGLESImageDraw = this.realOpenGLESImageDraw;
            OpenGLLogUtil.getInstance().logError(gl10, this);
        }
        }
    

        public override void drawRegion(GL10 gl, int32 viewHeight, float x_src, float y_src, float width, float height, int32 x, int32 y, int32 z)
        {
        this.openGLESImageDraw.drawRegion(gl, viewHeight, x_src, y_src, width, height, x, y, z);
        }
    

        public override void draw(GL10 gl, int32 x, int32 y, int32 z)
        {
        this.openGLESImageDraw.draw(gl, x, y, z);
        }
    }

    public class OpenGLESGL10Image_jAnon1 : OpenGLESImageDraw
    {
        public OpenGLESGL10Image jouter;
        public GLUtil glUtil;
        public DisplayInfoSingleton displayInfoSingleton;
        public FloatBuffer textureVertexFloatBuffer;
        public float[] regionTextureRectangleFloatArray;
        public FloatBuffer regionTextureVertexFloatBuffer;
        public float[] regionRectangleFloatArray;
        public FloatBuffer regionRectangleVertexFloatBuffer;
        public OpenGLESImageProperties openGLESImageProperties;

        public this(OpenGLESGL10Image jouter) : base()
        {
            this.jouter = jouter;
            this.glUtil = GLUtil.getInstance();
            this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
            this.textureVertexFloatBuffer = this.jouter.textureVertexFloatBuffer;
            this.regionTextureRectangleFloatArray = new float[8];
            this.regionTextureVertexFloatBuffer = ByteBuffer.allocateDirect((4 * 4) * 2).order(ByteOrder.nativeOrder()).asFloatBuffer();
            this.regionRectangleFloatArray = new float[] (0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f);
            this.regionRectangleVertexFloatBuffer = ByteBuffer.allocateDirect((4 * 4) * 3).order(ByteOrder.nativeOrder()).asFloatBuffer();
            this.openGLESImageProperties = this.jouter.openGLESImageProperties;
        }

        public override void drawRegion(GL10 gl, int32 viewHeight, float x_src, float y_src, float width, float height, int32 x, int32 y, int32 z)
        {
            int32 imageWidth = this.jouter.getWidth();
            int32 imageHeight = this.jouter.getHeight();
            this.regionRectangleFloatArray[7] = ((float)(viewHeight));
            this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] - height;
            this.regionRectangleFloatArray[3] = width;
            this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1];
            this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3];
            this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7];
            this.regionTextureRectangleFloatArray[0] = x_src / imageWidth;
            this.regionTextureRectangleFloatArray[1] = (y_src + height) / imageHeight;
            this.regionTextureRectangleFloatArray[2] = (x_src + width) / imageWidth;
            this.regionTextureRectangleFloatArray[3] = this.regionTextureRectangleFloatArray[1];
            this.regionTextureRectangleFloatArray[4] = this.regionTextureRectangleFloatArray[0];
            this.regionTextureRectangleFloatArray[5] = y_src / imageHeight;
            this.regionTextureRectangleFloatArray[6] = this.regionTextureRectangleFloatArray[2];
            this.regionTextureRectangleFloatArray[7] = this.regionTextureRectangleFloatArray[5];
            float u_center = (this.regionTextureRectangleFloatArray[0] + this.regionTextureRectangleFloatArray[2]) / 2.0f;
            float v_center = (this.regionTextureRectangleFloatArray[5] + this.regionTextureRectangleFloatArray[1]) / 2.0f;
            this.glUtil.rotateUVs(this.regionTextureRectangleFloatArray, ((float)(-((this.openGLESImageProperties.angle)))), u_center, v_center);
            gl.glPushMatrix();
            OpenGLESImageProcessor imageProcessor = this.jouter.imageProcessor;
            this.jouter.openGLESImageTranslate.translate(gl, this.jouter, ((float)(x)), ((float)(-((y)))));
            imageProcessor.scale(gl, this.openGLESImageProperties.scaleX, this.openGLESImageProperties.scaleY);
            imageProcessor.colorMask(gl, this.openGLESImageProperties.redf, this.openGLESImageProperties.greenf, this.openGLESImageProperties.bluef, this.openGLESImageProperties.alphaf);
            this.jouter.openGLESImageTranslate.translate2(gl, this.jouter);
            this.regionRectangleVertexFloatBuffer.put(this.regionRectangleFloatArray);
            this.glUtil.position(this.regionRectangleVertexFloatBuffer, 0);
            gl.glVertexPointer(3, GL10.JStatic.GL_FLOAT, 0, this.regionRectangleVertexFloatBuffer);
            gl.glEnableClientState(GL10.JStatic.GL_VERTEX_ARRAY);
            gl.glEnable(GL10.JStatic.GL_TEXTURE_2D);
            gl.glBindTexture(GL10.JStatic.GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
            gl.glEnableClientState(GL10.JStatic.GL_TEXTURE_COORD_ARRAY);
            this.regionTextureVertexFloatBuffer.put(this.regionTextureRectangleFloatArray);
            this.glUtil.position(this.regionTextureVertexFloatBuffer, 0);
            gl.glTexCoordPointer(2, GL10.JStatic.GL_FLOAT, 0, this.regionTextureVertexFloatBuffer);
            gl.glDrawArrays(GL10.JStatic.GL_TRIANGLE_STRIP, 0, 4);
            gl.glDisableClientState(GL10.JStatic.GL_VERTEX_ARRAY);
            gl.glDisableClientState(GL10.JStatic.GL_TEXTURE_COORD_ARRAY);
            gl.glDisable(GL10.JStatic.GL_TEXTURE_2D);
            gl.glPopMatrix();
        }

        public override void draw(GL10 gl, int32 x, int32 y, int32 z)
        {
            int32 width = this.jouter.getWidth();
            int32 height = this.jouter.getHeight();
            this.regionRectangleFloatArray[7] = ((float)(this.displayInfoSingleton.getLastHeight()));
            this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] - height;
            this.regionRectangleFloatArray[3] = ((float)(width));
            this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1];
            this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3];
            this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7];
            this.regionTextureRectangleFloatArray[0] = 0.0f;
            this.regionTextureRectangleFloatArray[1] = 1.0f;
            this.regionTextureRectangleFloatArray[2] = 1.0f;
            this.regionTextureRectangleFloatArray[3] = 1.0f;
            this.regionTextureRectangleFloatArray[4] = 0.0f;
            this.regionTextureRectangleFloatArray[5] = 0.0f;
            this.regionTextureRectangleFloatArray[6] = 1.0f;
            this.regionTextureRectangleFloatArray[7] = 0.0f;
            gl.glPushMatrix();
            this.jouter.openGLESImageTranslate.translate(gl, this.jouter, ((float)(x)), ((float)(-((y)))));
            OpenGLESImageProcessor imageProcessor = this.jouter.imageProcessor;
            imageProcessor.scale(gl, this.openGLESImageProperties.scaleX, this.openGLESImageProperties.scaleY);
            imageProcessor.colorMask(gl, this.openGLESImageProperties.redf, this.openGLESImageProperties.greenf, this.openGLESImageProperties.bluef, this.openGLESImageProperties.alphaf);
            this.jouter.openGLESImageTranslate.translate2(gl, this.jouter);
            this.regionRectangleVertexFloatBuffer.put(this.regionRectangleFloatArray);
            this.glUtil.position(this.regionRectangleVertexFloatBuffer, 0);
            gl.glVertexPointer(3, GL10.JStatic.GL_FLOAT, 0, this.regionRectangleVertexFloatBuffer);
            gl.glEnableClientState(GL10.JStatic.GL_VERTEX_ARRAY);
            gl.glEnable(GL10.JStatic.GL_TEXTURE_2D);
            gl.glBindTexture(GL10.JStatic.GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
            gl.glEnableClientState(GL10.JStatic.GL_TEXTURE_COORD_ARRAY);
            this.glUtil.rotateUVs(this.regionTextureRectangleFloatArray, ((float)(-((this.openGLESImageProperties.angle)))), 0.5f, 0.5f);
            this.glUtil.position(this.textureVertexFloatBuffer, 0);
            this.textureVertexFloatBuffer.put(this.regionTextureRectangleFloatArray);
            this.glUtil.position(this.textureVertexFloatBuffer, 0);
            gl.glTexCoordPointer(2, GL10.JStatic.GL_FLOAT, 0, this.textureVertexFloatBuffer);
            gl.glDrawArrays(GL10.JStatic.GL_TRIANGLE_STRIP, 0, 4);
            gl.glDisableClientState(GL10.JStatic.GL_VERTEX_ARRAY);
            gl.glDisableClientState(GL10.JStatic.GL_TEXTURE_COORD_ARRAY);
            gl.glDisable(GL10.JStatic.GL_TEXTURE_2D);
            gl.glPopMatrix();
        }
    }
}

