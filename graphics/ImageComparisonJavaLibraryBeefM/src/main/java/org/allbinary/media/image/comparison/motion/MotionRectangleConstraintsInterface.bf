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

    public interface MotionRectangleConstraintsInterface
    {
        int32 getMaxMotionRectangles();
        Dimension getMinDimension();
        int32 getMinArea();
        Dimension getMaxDimension();
        bool isTooSmall(Rectangle rectangle);
        bool isAreaTooSmall(Rectangle rectangle);
        bool isTooBig(Rectangle rectangle);
        bool isValid(Object frame, BufferedImage bufferedImage, Rectangle rectangle);
    }
}

