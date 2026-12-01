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

    public class Input
    {
        public int32 id;
        public String name;

        public void jfields_Input()
        {
            this.name = StringUtil.getInstance().EMPTY_STRING;
        }
    

        public this(int32 id, String name)
        {
            this.jfields_Input();
        this.setId(id);
        this.setName(name);
        }
    

        public virtual int32 getId()
        {
        return this.id;
        }
    

        public void setId(int32 key)
        {
        this.id = key;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public void setName(String keyName)
        {
        this.name = keyName;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("Name: ");
        stringBuffer.append_(this.getName());
        stringBuffer.append_(" Id: ");
        stringBuffer.appendint(this.getId());
        return JR.toString(stringBuffer);
        }
    }
}

