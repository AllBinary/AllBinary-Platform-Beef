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
        public CommonStrings commonStrings;
        public PlatformTextureBaseFactory textureFactory;
        public PlatformBitmapBase openGLBitmap;
        public OpenGLESImageProperties openGLESImageProperties;
        public OpenGLESImageProcessor imageProcessor;
        public OpenGLESImageTranslate openGLESImageTranslate;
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
            this.commonStrings = CommonStrings.getInstance();
            this.openGLESImageProperties = new OpenGLESImageProperties();
            this.imageProcessor = OpenGLESImageProcessor.getInstance();
            this.openGLESImageTranslate = OpenGLESImageTranslate.getInstance();
        }
    

        public this(Image image, PlatformBitmapBaseFactory bitmapFactory, PlatformTextureBaseFactory textureFactory)
        {
            this.jfields_OpenGLESImage();
        this.openGLBitmap = bitmapFactory.createBitmap(image);
        this.textureFactory = textureFactory;
        }
    

        public virtual void set(GL gl)
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return; }
        }
    

        public virtual bool initTexture(GL10 gl)
        {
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
    }
}

