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

    public class ProgressCanvasFactory
    {
        public static Object PROGRESS_FORM_SCREEN;

        static this()
        {
            ProgressCanvasFactory.PROGRESS_FORM_SCREEN = NullUtil.getInstance().NULL_OBJECT;
        }

        public this()
        {
        }
    

        public static ProgressCanvas getInstance()
        {
        if (JR.same(ProgressCanvasFactory.PROGRESS_FORM_SCREEN, NullUtil.getInstance().NULL_OBJECT))
        {
            ProgressCanvasFactory.PROGRESS_FORM_SCREEN = new AndroidBasicTitleProgressBar(StringUtil.getInstance().EMPTY_STRING, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
        }
        return ((ProgressCanvas)(Object)(ProgressCanvasFactory.PROGRESS_FORM_SCREEN));
        }
    

        public static PaintableInterface getLazyInstance()
        {
        return NullPaintable.getInstance();
        }
    }
}

