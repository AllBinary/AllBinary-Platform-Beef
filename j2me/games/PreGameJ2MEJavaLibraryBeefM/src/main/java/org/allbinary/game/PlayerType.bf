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

    public class PlayerType
    {
        public int32 id;
        public String name;

        public void jfields_PlayerType()
        {
            this.name = StringUtil.getInstance().EMPTY_STRING;
        }
    

        public this(String name, int32 value)
        {
            this.jfields_PlayerType();
        this.name = name;
        this.id = value;
        }
    

        public virtual int32 getId()
        {
        return this.id;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public override String toString()
        {
        return this.getName();
        }
    }
}

