// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class GroupCommonFactory
    {
        public Object ID;
        public String GROUP_NAME_LABEL;
        public String ID_LABEL;
        public String ADDING_LABEL;
        public String TO_LABEL;
        public static Object instance;

        static this()
        {
            GroupCommonFactory.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public this()
        {
            this.jfields_GroupCommonFactory();
        }

        public void jfields_GroupCommonFactory()
        {
            this.ID = SmallIntegerSingletonFactory.getInstance().getAt(10);
            this.GROUP_NAME_LABEL = "Group Name: ";
            this.ID_LABEL = " Id: ";
            this.ADDING_LABEL = "Adding: ";
            this.TO_LABEL = " to: ";
        }
    

        public static GroupCommonFactory getInstance()
        {
        if (JR.same(GroupCommonFactory.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            GroupCommonFactory.instance = new GroupCommonFactory();
        }
        return ((GroupCommonFactory)(Object)(GroupCommonFactory.instance));
        }
    }
}

