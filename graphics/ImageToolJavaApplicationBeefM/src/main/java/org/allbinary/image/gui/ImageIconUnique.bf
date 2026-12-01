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

    public class ImageIconUnique : ImageIcon
    {
        public int32 id;
    

        public this(BufferedImage bufferedImage, int32 index) : base(bufferedImage)
        {
        
        this.setId(index);
        }
    

        public virtual int32 getId()
        {
        return this.id;
        }
    

        public virtual void setId(int32 id)
        {
        this.id = id;
        }
    }
}

