// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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

    public class RTSScrollSelectionFormFactory
    {

        public this()
        {
        }
    

        public static ScrollSelectionForm getInstance(String formLabel, ABCustomItem[] items)
        {
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        TouchButtonLocationHelper touchButtonLocationHelper = new TouchButtonLocationHelper();
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        int32 menuX = CommonButtons.getInstance().STANDARD_BUTTON_SIZE + touchButtonLocationHelper.getColumnsRemainderHalf();
        int32 width = displayInfo.getLastWidth() - (menuX * 2);
        Rectangle menuRectangle = new Rectangle(PointFactory.getInstance().createXY(menuX, 16), width, CommonButtons.getInstance().STANDARD_BUTTON_SIZE);
        return MultipleScrollSelectionHorizontalForm.createForm(formLabel, items, menuRectangle, FormTypeFactory.getInstance().HORIZONTAL_FORM, 0, basicColorFactory.BLACK, basicColorFactory.WHITE);
        }
    }
}

