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

    public class ColorCacheable : CacheableInterface
    {
        public Object key;
        public Color color;
    

        public this(Object key)
        {
        this.key = key;
        this.color = new Color(JR.intValue((((Object)(key)))));
        }
    

        public virtual Object getKey()
        {
        return this.key;
        }
    

        public virtual Color getColor()
        {
        return this.color;
        }
    

        public virtual void setColor(Color color)
        {
        this.color = color;
        }
    }
}

