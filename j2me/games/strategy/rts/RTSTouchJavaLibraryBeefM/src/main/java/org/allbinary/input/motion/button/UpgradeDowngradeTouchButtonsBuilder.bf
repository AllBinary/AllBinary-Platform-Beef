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

    public class UpgradeDowngradeTouchButtonsBuilder : BaseTouchInput
    {
        public LogUtil logUtil;

        public this()
        {
            this.jfields_UpgradeDowngradeTouchButtonsBuilder();
        }

        public void jfields_UpgradeDowngradeTouchButtonsBuilder()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public override BasicArrayList getList()
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            BasicArrayList list = new BasicArrayListD();
            TouchButtonLocationHelper touchButtonLocationHelper = new TouchButtonLocationHelper();
            CellPositionFactory cellPositionFactory = CellPositionFactory.getInstance();
            BasicTouchButtonCellPositionFactory basicTouchButtonCellPositionFactory = new BasicTouchButtonCellPositionFactory();
            if ((!JR.same(basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_LEFT, cellPositionFactory.NONE)) && (!JR.same(basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_RIGHT, cellPositionFactory.NONE)))
            {
                CommonButtons commonButtons = CommonButtons.getInstance();
                TouchButton UP = TouchButton.createButton(BasicTouchInputFactory.getInstance().SPECIAL_BUTTON_TWO, TouchButtonUpgradeResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
                TouchButton DOWN = TouchButton.createButton(BasicTouchInputFactory.getInstance().SPECIAL_BUTTON_ONE, TouchButtonDowngradeResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
                list.add(UP);
                list.add(DOWN);
            }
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

