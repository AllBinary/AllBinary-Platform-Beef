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

    public class BufferedImageFrameCacheable : CacheableInterface
    {
        public Object frame;
        public BufferedImage bufferedImage;
    

        public this(BufferedImage bufferedImage, Object frame)
        {
        this.frame = frame;
        this.setBufferedImage(bufferedImage);
        }
    

        public virtual Object getKey()
        {
        return this.frame;
        }
    

        public virtual BufferedImage getBufferedImage()
        {
        return this.bufferedImage;
        }
    

        public void setBufferedImage(BufferedImage bufferedImage)
        {
        this.bufferedImage = bufferedImage;
        }
    

        public virtual Object getFrame()
        {
        return this.frame;
        }
    

        public virtual void setFrame(Object frame)
        {
        this.frame = frame;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(JR.getClass(this));
        stringBuffer.append_(" Frame: ");
        stringBuffer.appendlong(this.getFrame());
        return JR.toString(stringBuffer);
        }
    }
}

