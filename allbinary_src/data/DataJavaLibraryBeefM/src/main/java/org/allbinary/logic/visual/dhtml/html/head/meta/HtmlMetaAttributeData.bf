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

    public class HtmlMetaAttributeData
    {
        public int32 id;
        public String name;
    

        public this(int32 id, String value)
        {
        this.name = value;
        this.id = id;
        }
    

        public virtual bool equals(HtmlMetaAttributeData htmlMetaAttributeData)
        {
        if (htmlMetaAttributeData.id == this.id)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public override String toString()
        {
        return this.name;
        }
    }
}

