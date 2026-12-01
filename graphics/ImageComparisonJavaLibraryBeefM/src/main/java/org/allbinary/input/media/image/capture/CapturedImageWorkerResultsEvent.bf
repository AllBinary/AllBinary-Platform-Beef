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

    public class CapturedImageWorkerResultsEvent : AllBinaryEventObject
    {
        public Object frame;
        public BufferedImage bufferedImage;
    

        public this(Object anyType, Object frame, BufferedImage bufferedImage) : base(anyType)
        {
        
        this.frame = frame;
        this.setBufferedImage(bufferedImage);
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
    }
}

