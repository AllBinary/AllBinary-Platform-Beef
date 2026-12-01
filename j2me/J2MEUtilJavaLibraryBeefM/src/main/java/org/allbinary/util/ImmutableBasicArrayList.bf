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

    public class ImmutableBasicArrayList : BasicArrayListS
    {
        public String name;
    

        public this(String name, int32 size) : base(size)
        {
        
        this.name = name;
        }
    

        public override bool add(Object e)
        {
        ForcedLogUtil.log(this.name, this);
        return true;
        }
    

        public override void addAt(int32 index, Object element)
        {
        ForcedLogUtil.log(this.name, this);
        }
    

        public override String toString()
        {
        return this.name;
        }
    }
}

