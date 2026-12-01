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

    public class BaseBasicArrayListCache
    {
        public BasicArrayList list;

        public this()
        {
            this.jfields_BaseBasicArrayListCache();
        }

        public void jfields_BaseBasicArrayListCache()
        {
            this.list = new BasicArrayListD();
        }
    

        public virtual String log()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("S: ");
        stringBuffer.appendint(this.list.size());
        return JR.toString(stringBuffer);
        }
    }
}

