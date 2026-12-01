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

    public class ImageCacheable
    {
        public String name;

        public void jfields_ImageCacheable()
        {
            this.name = StringUtil.getInstance().EMPTY_STRING;
        }
    

        public this(String name, Object anyType)
        {
            this.jfields_ImageCacheable();
        }
    

        public virtual Object getKey()
        {
        return this.name;
        }
    

        public override String toString()
        {
        return this.name;
        }
    }
}

