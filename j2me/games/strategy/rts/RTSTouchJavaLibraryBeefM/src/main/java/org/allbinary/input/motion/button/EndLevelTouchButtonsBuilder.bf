// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2007 AllBinary 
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

    public class EndLevelTouchButtonsBuilder : TouchButtonsListBuilder
    {
        public LogUtil logUtil;

        public this()
        {
            this.jfields_EndLevelTouchButtonsBuilder();
        }

        public void jfields_EndLevelTouchButtonsBuilder()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public override BasicArrayList getList()
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            BasicArrayList list = new BasicArrayListD();
            list.addAllList(new BasicTouchButtonsBuilder().getList());
            list.addAllList(new BuildingScrollTouchButtonsBuilder().getList());
            list.addAllList(new UpgradeDowngradeTouchButtonsBuilder().getList());
            this.addList(list);
            return list;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            return BasicArrayListUtil.getInstance().getImmutableInstance();
        }
        }
    }
}

