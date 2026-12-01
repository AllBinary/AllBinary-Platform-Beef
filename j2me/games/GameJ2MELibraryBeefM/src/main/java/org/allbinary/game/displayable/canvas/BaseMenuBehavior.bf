// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class BaseMenuBehavior
    {
        public static BaseMenuBehavior instance;

        static this()
        {
            BaseMenuBehavior.instance = new BaseMenuBehavior();
        }

        public this()
        {
        }
    

        public static BaseMenuBehavior getInstance()
        {
        return BaseMenuBehavior.instance;
        }
    

        public virtual void onDisplayChangeEvent(AllBinaryGameCanvas allBinaryGameCanvas, DisplayChangeEvent displayChangeEvent)
        {
        }
    

        public virtual void initSpecialPaint(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        allBinaryGameCanvas.setNonBotPaintableP(NullPaintable.getInstance());
        }
    

        public virtual void initMenu(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        }
    

        public virtual void updateMenu(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        }
    

        public virtual void popupMenu(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        }
    

        public virtual void closeMenu(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        }
    }
}

