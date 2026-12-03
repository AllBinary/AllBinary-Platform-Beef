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

    public class GroupFactory
    {
        public LogUtil logUtil;
        public Group[] NULL_GROUP_ARRAY;
        public BasicArrayList list;
        public int32 index;
        public static GroupFactory instance;

        static this()
        {
            GroupFactory.instance = new GroupFactory();
        }

        public this()
        {
            this.jfields_GroupFactory();
        }

        public void jfields_GroupFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.NULL_GROUP_ARRAY = new Group[0];
            this.list = new BasicArrayListD();
            this.index = 0;
        }
    

        public static GroupFactory getInstance()
        {
        return GroupFactory.instance;
        }
    

        public virtual Group getNextGroup()
        {
        Group group = ((Group)(Object)(this.list.objectArray[this.index]));
        this.index++;
        return group;
        }
    

        public virtual Group getNextGroupByName(String name)
        {
        Group group = this.getNextGroup();
        group.setName(name);
        return group;
        }
    

        public virtual void init(int16 groups, String[] nameArray)
        {
        StringMaker stringMaker = new StringMaker();
        StringUtil stringUtil = StringUtil.getInstance();
        String TEAM = "Team ";
        this.list.clear();
        this.index = 0;
        int32 size = this.list.size();
        String name = null;
        while (size < groups)
        {
            name = stringUtil.EMPTY_STRING;
            if (size < ((int32)nameArray.Count))
            {
                name = nameArray[size];
            }
            else
            {
                stringMaker.delete_(0, stringMaker.length());
                name = JR.toString(stringMaker.append_(TEAM).appendint(size));
            }
            this.list.add(new Group(name, ((int16)((size + 3)))));
            size++;
        }
        }
    }
}

