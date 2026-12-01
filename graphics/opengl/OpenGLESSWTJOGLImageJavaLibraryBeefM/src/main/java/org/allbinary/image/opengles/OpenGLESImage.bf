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

    public class OpenGLESImage : Image, OpenGLSurfaceChangedInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public PlatformTextureBaseFactory textureFactory;
        public PlatformBitmapBase openGLBitmap;
        public OpenGLESImageProcessor imageProcessor;
        public OpenGLESImageTranslate openGLESImageTranslate;
        public OpenGLESImageProperties openGLESImageProperties;
        public static OpenGLESImage NULL_OPENGL_IMAGE;
        public static BasicArrayList texture2dList;
        public const int32 TYPE = 4;

        static this()
        {
            OpenGLESImage.NULL_OPENGL_IMAGE = new OpenGLESImage(NullImage.NULL_IMAGE, PlatformBitmapBaseFactory.NULL_PLATFORM_BITMAP_BASE_FACTORY, PlatformTextureBaseFactory.NULL_PLATFORM_TEXTURE_BASE_FACTORY);
            OpenGLESImage.texture2dList = new BasicArrayListD();
        }

        public void jfields_OpenGLESImage()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.imageProcessor = OpenGLESImageProcessor.getInstance();
            this.openGLESImageTranslate = OpenGLESImageTranslate.getInstance();
            this.openGLESImageProperties = new OpenGLESImageProperties();
        }
    

        public this(Image image, PlatformBitmapBaseFactory bitmapFactory, PlatformTextureBaseFactory textureFactory) : base(image.getName(), PostLoadImageProcessor.NULL_POST_LOAD_IMAGE_PROCESSOR)
        {
            this.jfields_OpenGLESImage();
        
        this.openGLBitmap = bitmapFactory.createBitmap(image);
        this.textureFactory = textureFactory;
        OpenGLImageCacheFactory.getInstance().init(this);
        this.platformImage = OpenGLESPostLoadPlatformImage.getInstance();
        }
    

        public override int32 getHeight()
        {
        return ((int32)((this.openGLBitmap.getHeight() * this.openGLESImageProperties.scaleY2)));
        }
    

        public override int32 getWidth()
        {
        return ((int32)((this.openGLBitmap.getWidth() * this.openGLESImageProperties.scaleX2)));
        }
    

        public virtual void set(GL gl)
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return; }
        }
    

        public virtual bool initTexture(GL10 gl)
        {
        if (!(OpenGLESImage.texture2dList.contains(this)))
        {
            OpenGLESImage.texture2dList.add(this);
            int32[] textures = new int32[1];
            gl.glEnable(GL10.JStatic.GL_TEXTURE_2D);
            if (this.openGLESImageProperties.textureID != (-1))
            {
                textures[0] = this.openGLESImageProperties.textureID;
                gl.glDeleteTextures(1, textures, 0);
            }
            gl.glGenTextures(1, textures, 0);
            this.openGLESImageProperties.textureID = textures[0];
            gl.glBindTexture(GL10.JStatic.GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
            gl.glTexParameterf(GL10.JStatic.GL_TEXTURE_2D, GL10.JStatic.GL_TEXTURE_MIN_FILTER, GL10.JStatic.GL_NEAREST);
            gl.glTexParameterf(GL10.JStatic.GL_TEXTURE_2D, GL10.JStatic.GL_TEXTURE_WRAP_S, GL10.JStatic.GL_CLAMP_TO_EDGE);
            gl.glTexParameterf(GL10.JStatic.GL_TEXTURE_2D, GL10.JStatic.GL_TEXTURE_WRAP_T, GL10.JStatic.GL_CLAMP_TO_EDGE);
            return true;
        }
        return false;
        }
    

        public virtual void drawRegion(GL10 gl, int32 viewHeight, float x_src, float y_src, float width, float height, int32 x, int32 y, int32 z)
        {
        }
    

        public virtual void draw(GL10 gl, int32 x, int32 y, int32 z)
        {
        }
    

        public override int32 getType()
        {
        return OpenGLESImage.TYPE;
        }
    

        public override String toString()
        {
        GraphicsStrings graphicsStrings = GraphicsStrings.getInstance();
        return JR.toString(new StringMaker().append_(this.getName()).append_(base.toString()).append_(graphicsStrings.OPACITY).appendfloat(this.openGLESImageProperties.alphaf));
        }
    }
}

