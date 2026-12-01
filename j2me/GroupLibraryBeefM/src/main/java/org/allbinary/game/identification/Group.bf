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

    public class Group : GroupInterface
    {
        public String name;
        public int16 teamId;
        public String string_;

        public void jfields_Group()
        {
            this.name = StringUtil.getInstance().EMPTY_STRING;
            this.string_ = StringUtil.getInstance().EMPTY_STRING;
        }
    

        public this(String teamName, int16 teamId)
        {
            this.jfields_Group();
        this.teamId = teamId;
        this.setName(teamName);
        }
    

        public virtual String getGroupName()
        {
        return this.name;
        }
    

        public virtual void setName(String name)
        {
        this.name = name;
        GroupCommonFactory groupCommonFactory = GroupCommonFactory.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(groupCommonFactory.GROUP_NAME_LABEL);
        stringBuffer.append_(this.name);
        stringBuffer.append_(groupCommonFactory.ID_LABEL);
        stringBuffer.appendshort(this.teamId);
        this.string_ = JR.toString(stringBuffer);
        }
    

        public virtual int16 getGroupId()
        {
        return this.teamId;
        }
    

        public override String toString()
        {
        return this.string_;
        }
    }
}

