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

    public class HtmlTags
    {
        public BasicArrayList htmlTagVector;
    

        public this()
        {
        this.htmlTagVector = new BasicArrayListD();
        }
    

        public virtual HtmlTag get(int32 index)
        {
        return ((HtmlTag)(Object)(this.htmlTagVector.get(index)));
        }
    

        public virtual void add(HtmlTag htmlTag)
        {
        this.htmlTagVector.add(htmlTag);
        }
    

        public virtual int32 size()
        {
        return this.htmlTagVector.size();
        }
    }
}

