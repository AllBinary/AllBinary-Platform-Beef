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

    public class CompositeGroup
    {
        public LogUtil logUtil;
        public Group groupInterface;
        public BasicArrayList list;

        public void jfields_CompositeGroup()
        {
            this.logUtil = LogUtil.getInstance();
            this.list = new BasicArrayListD();
        }
    

        public this(Group groupInterface)
        {
            this.jfields_CompositeGroup();
        this.groupInterface = groupInterface;
        }
    

        public virtual void clear()
        {
        this.list.clear();
        }
    

        public virtual void add(Group groupInterface)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        GroupCommonFactory groupCommonFactory = GroupCommonFactory.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(groupCommonFactory.ADDING_LABEL);
        stringBuffer.append_(JR.toString(groupInterface));
        stringBuffer.append_(groupCommonFactory.TO_LABEL);
        stringBuffer.append_(StringUtil.getInstance().toString(this.groupInterface));
        this.logUtil.putF(JR.toString(stringBuffer), this, commonStrings.ADD);
        this.list.add(groupInterface);
        }
    

        public virtual bool isInGroup(Group groupInterface)
        {
        if (this.list.contains(groupInterface))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual Group getGroup()
        {
        return this.groupInterface;
        }
    }
}

