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

    public class BasicTouchButtonsBuilder : BaseTouchInput
    {
        public LogUtil logUtil;
        public static BasicTouchButtonsBuilder SINGLETON;

        static this()
        {
            BasicTouchButtonsBuilder.SINGLETON = new BasicTouchButtonsBuilder();
        }

        public this()
        {
            this.jfields_BasicTouchButtonsBuilder();
        }

        public void jfields_BasicTouchButtonsBuilder()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static BaseTouchInput getInstance()
        {
        return BasicTouchButtonsBuilder.SINGLETON;
        }
    

        public override BasicArrayList getList()
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.GET_LIST);
            BasicArrayList list = new BasicArrayListD();
            return list;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_LIST, e);
            return BasicArrayListUtil.getInstance().getImmutableInstance();
        }
        }
    }
}

