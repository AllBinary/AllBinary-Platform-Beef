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

    public class ImageProcessorInput
    {
        public BufferedImage[] bufferedImageArray;
        public File[] files;
    

        public this(File[] files, BufferedImage[] bufferedImageArray) : base()
        {
        
        this.bufferedImageArray = bufferedImageArray;
        this.files = files;
        }
    

        public virtual BufferedImage[] getBufferedImageArray()
        {
        return this.bufferedImageArray;
        }
    

        public virtual File[] getFiles()
        {
        return this.files;
        }
    }
}

