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

    public class OpenGLESGL11ExtImage : OpenGLESImage
    {
        public LogUtil logUtil;
        public int32 a;
        public int32[] rectangle;

        public void jfields_OpenGLESGL11ExtImage()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(Image image, PlatformBitmapBaseFactory bitmapFactory, PlatformTextureBaseFactory textureFactory) : base(image, bitmapFactory, textureFactory)
        {
            this.jfields_OpenGLESGL11ExtImage();
        
        this.onDisplayChangeEvent(DisplayInfoSingleton.getInstance().displayChangeEvent);
        this.rectangle = new int32[] (0, this.getHeight(), this.getWidth(), -((this.getHeight())));
        }
    

        public virtual void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "onResize");
            this.a = DisplayInfoSingleton.getInstance().getLastHeight() - this.getHeight();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onResize", e);
        }
        }
    

        public override void set(GL gl)
        {
        this.onDisplayChangeEvent(DisplayInfoSingleton.getInstance().displayChangeEvent);
        GL11 gl11 = ((GL11)(Object)(gl));
        if (base.initTexture(gl11))
        {
            this.textureFactory.load(gl11, GL10.JStatic.GL_TEXTURE_2D, 0, this, 0, true);
            gl11.glTexParameteriv(GL10.JStatic.GL_TEXTURE_2D, GL11Ext.JStatic.GL_TEXTURE_CROP_RECT_OES, this.rectangle, 0);
            gl11.glDisable(GL10.JStatic.GL_TEXTURE_2D);
            OpenGLLogUtil.getInstance().logError(gl11, this);
        }
        }
    

        public override void draw(GL10 gl, int32 x, int32 y, int32 z)
        {
        gl.glEnable(GL10.JStatic.GL_TEXTURE_2D);
        gl.glBindTexture(GL10.JStatic.GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
        GL11Ext gl11Ext = ((GL11Ext)(Object)(gl));
        gl11Ext.glDrawTexfOES(((float)(x)), ((float)((this.a - y))), ((float)(z)), ((float)(this.getWidth())), ((float)(this.getHeight())));
        gl.glDisable(GL10.JStatic.GL_TEXTURE_2D);
        }
    }
}

