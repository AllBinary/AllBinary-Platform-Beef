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

    public class IIOImageCacheable : CacheableInterface
    {
        public String key;
        public IIOImage iioImage;
    

        public this(String key)
        {
        this.key = key;
        }
    

        public virtual Object getKey()
        {
        return this.key;
        }
    

        public virtual void setBufferedImage(BufferedImage bufferedImage)
        {
        this.setIioImage(new IIOImage(bufferedImage, null, null));
        }
    

        public virtual IIOImage getIioImage()
        {
        return this.iioImage;
        }
    

        public void setIioImage(IIOImage iioImage)
        {
        this.iioImage = iioImage;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(JR.getClass(this));
        stringBuffer.append_(" Reusable IIOImage");
        return JR.toString(stringBuffer);
        }
    }
}

