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

    public class BaseTouchInput
    {
        public CommonStrings commonStrings;
        public BasicArrayListUtil basicArrayListUtil;

        public void jfields_BaseTouchInput()
        {
            this.commonStrings = CommonStrings.getInstance();
            this.basicArrayListUtil = BasicArrayListUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_BaseTouchInput();
        }
    

        public virtual BasicArrayList getList()
        {
        return this.basicArrayListUtil.getImmutableInstance();
        }
    

        public override String toString()
        {
        return JR.getClass(this);
        }
    }
}

