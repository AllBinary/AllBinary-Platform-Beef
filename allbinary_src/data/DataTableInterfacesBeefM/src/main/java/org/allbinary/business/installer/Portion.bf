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

    public class Portion
    {
        public Object current;
        public Object total;
    

        public this(HashMap hashMap)
        {
        this.current = ((Object)(hashMap.get("current")));
        this.total = ((Object)(hashMap.get("total")));
        }
    

        public virtual Object getCurrent()
        {
        return this.current;
        }
    

        public virtual Object getTotal()
        {
        return this.total;
        }
    }
}

