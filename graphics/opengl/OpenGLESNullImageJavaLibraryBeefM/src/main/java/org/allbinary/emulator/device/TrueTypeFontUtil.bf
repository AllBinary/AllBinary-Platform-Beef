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

    public class TrueTypeFontUtil : TrueTypeFontUtilBase
    {
        public OpenGLESImage fontImage;
        public static TrueTypeFontUtil instance;

        static this()
        {
            TrueTypeFontUtil.instance = new TrueTypeFontUtil();
        }

        public void jfields_TrueTypeFontUtil()
        {
            this.fontImage = OpenGLESImage.NULL_OPENGL_IMAGE;
        }
    

        public static TrueTypeFontUtil getInstance()
        {
        return TrueTypeFontUtil.instance;
        }
    

        public this() : base(1)
        {
            this.jfields_TrueTypeFontUtil();
        
        }
    

        public override int32 getAsTextureSize(int32 textureSize)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public override int32 getCellSize(int32 cellSize)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual Image getFontBitmap(String filename, int32 fontSize, int32 cellSize, BasicColor basicColor)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void saveFontAtlasAsFile()
        {
        }
    

        public virtual Image getFontBitmapGL(GL10 gl, String filename, int32 cellSize, BasicColor basicColor)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32[] getFontWidths(String filename, int32 fontSize)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

