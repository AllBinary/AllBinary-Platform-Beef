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

    public class InputImageIOInterfaceFactory
    {
    

        public this()
        {
        }
    

        public static ImageIOInterface getInstance(InputImageType imageType)
        {
        if (JR.same(imageType, InputImageType.CAPTURE))
        {
            return new CapturedImageInputOutput();
        }
        else if (JR.same(imageType, InputImageType.COMPARISON))
        {
            return new ComparisonImageInputOutput();
        }
        else if (JR.same(imageType, InputImageType.MOTION))
        {
            return new MotionRectanglesImageInputOutput();
        }
        else
        {
            { JR.Throw(new JException(JR.cat("No ImageIOInterface for: ", JR.str(JR.toString(imageType))))); return default; }
        }
        }
    }
}

