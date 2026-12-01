// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2007 AllBinary 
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

    public class CacheType
    {
        public String vendor;
        public String type;
    

        public this(String vendor, String type)
        {
        this.vendor = vendor;
        this.type = type;
        }
    

        public virtual String getVendor()
        {
        return this.vendor;
        }
    

        public virtual String getType()
        {
        return this.type;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("CacheType: Vendor: ");
        stringBuffer.append_(this.getVendor());
        stringBuffer.append_(" Type: ");
        stringBuffer.append_(this.getType());
        return JR.toString(stringBuffer);
        }
    }
}

