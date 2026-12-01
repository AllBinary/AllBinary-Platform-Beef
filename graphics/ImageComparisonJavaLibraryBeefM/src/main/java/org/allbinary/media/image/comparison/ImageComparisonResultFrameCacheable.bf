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

    public class ImageComparisonResultFrameCacheable : CacheableInterface
    {
        public Object frame;
        public ImageComparisonResult imageComparisonResult;
    

        public this(ImageComparisonResult imageComparisonResult, Object frame)
        {
        this.setImageComparisonResult(imageComparisonResult);
        this.frame = frame;
        }
    

        public virtual Object getKey()
        {
        return this.frame;
        }
    

        public virtual Object getFrame()
        {
        return this.frame;
        }
    

        public virtual void setFrame(Object frame)
        {
        this.frame = frame;
        }
    

        public virtual ImageComparisonResult getImageComparisonResult()
        {
        return this.imageComparisonResult;
        }
    

        public virtual void setImageComparisonResult(ImageComparisonResult imageComparisonResult)
        {
        this.imageComparisonResult = imageComparisonResult;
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

