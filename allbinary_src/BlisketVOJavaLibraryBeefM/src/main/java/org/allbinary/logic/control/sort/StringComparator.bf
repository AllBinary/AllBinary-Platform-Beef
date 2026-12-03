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

    public class StringComparator : Comparator
    {
    

        public this()
        {
        }
    

        public virtual int32 compare(Object anyType, Object object2)
        {
        String string_ = ((String)(Object)(anyType));
        String string2 = ((String)(Object)(object2));
        return JString.compareTo(string_, string2);
        }
    }
}

