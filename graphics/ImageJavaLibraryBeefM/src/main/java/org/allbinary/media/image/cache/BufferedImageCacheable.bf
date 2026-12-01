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

    public class BufferedImageCacheable : CacheableInterface
    {
        public BufferedImageInfo key;
        public BufferedImage bufferedImage;
    

        public this(BufferedImageInfo key)
        {
        this.key = key;
        this.setBufferedImage(new BufferedImage(key.getWidth(), key.getHeight(), key.getType()));
        }
    

        public virtual Object getKey()
        {
        return this.key;
        }
    

        public virtual BufferedImage getBufferedImage()
        {
        return this.bufferedImage;
        }
    

        public void setBufferedImage(BufferedImage bufferedImage)
        {
        this.bufferedImage = bufferedImage;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(JR.getClass(this));
        stringBuffer.append_(" ");
        stringBuffer.append_(JR.toString(this.getKey()));
        return JR.toString(stringBuffer);
        }
    }
}

