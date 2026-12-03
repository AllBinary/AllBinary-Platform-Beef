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

    public class AllMotionRectangles : MotionRectangles
    {
        public const String NAME = "allMotionRectangles_";
    

        public this(ImageComparisonResult imageComparisonResult) : base(AllMotionRectangles.NAME, imageComparisonResult)
        {
        
        this.createMotionRectangles(imageComparisonResult);
        }
    

        public void createMotionRectangles(ImageComparisonResult imageComparisonInfo)
        {
        BasicArrayList vector = imageComparisonInfo.getNonMatchingPixelVector();
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            PixelDelta pixelDelta = ((PixelDelta)(Object)(vector.get(index)));
            this.addPixelDeltaToAMotionRectangle(pixelDelta);
        }
        }
    

        public bool addPixelDeltaToExistingMotionRectangle(PixelDelta pixelDelta)
        {
        BasicArrayList vector = this.getVector();
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            MotionRectangle motionRectangle = ((MotionRectangle)(Object)(vector.get(index)));
            if (this.shouldPixelDeltaPartOfMotionRectangle(motionRectangle, pixelDelta))
            {
                int32 newWidth = pixelDelta.getPoint().getX() - motionRectangle.getRectangle().x;
                int32 newHeight = pixelDelta.getPoint().getY() - motionRectangle.getRectangle().y;
                if (newWidth < motionRectangle.getRectangle().width)
                {
                    newWidth = motionRectangle.getRectangle().width;
                }
                if (newHeight < motionRectangle.getRectangle().height)
                {
                    newHeight = motionRectangle.getRectangle().height;
                }
                motionRectangle.getRectangle().setSize(newWidth, newHeight);
                return true;
            }
        }
        return false;
        }
    

        public void addPixelDeltaToAMotionRectangle(PixelDelta pixelDelta)
        {
        if (!(this.addPixelDeltaToExistingMotionRectangle(pixelDelta)))
        {
            Rectangle newRectangle = new Rectangle(pixelDelta.getPoint().getX(), pixelDelta.getPoint().getY(), 1, 1);
            MotionRectangle motionRectangle = new MotionRectangle(newRectangle);
            motionRectangle.getPixelDeltaVector().add(pixelDelta);
            this.getVector().add(motionRectangle);
        }
        }
    

        public bool shouldPixelDeltaPartOfMotionRectangle(MotionRectangle motionRectangle, PixelDelta pixelDelta)
        {
        bool isPixelLeftOfTheRectangle = false;
        if (motionRectangle.getRectangle().y > pixelDelta.getPoint().getY())
        {
            { JR.Throw(new JException("PixelAboveTheRectangle")); return default; }
        }
        if (motionRectangle.getRectangle().x > pixelDelta.getPoint().getX())
        {
            isPixelLeftOfTheRectangle = true;
        }
        if (!(isPixelLeftOfTheRectangle))
        {
            return this.isPixelDeltaLikelyPartOfMotionRectangle(motionRectangle, pixelDelta);
        }
        return false;
        }
    

        public bool isPixelDeltaLikelyPartOfMotionRectangle(MotionRectangle motionRectangle, PixelDelta pixelDelta)
        {
        int32 maxX = motionRectangle.getRectangle().x + motionRectangle.getRectangle().width;
        int32 maxY = motionRectangle.getRectangle().y + motionRectangle.getRectangle().height;
        int32 horizontalDistance = pixelDelta.getPoint().getX() - maxX;
        int32 verticalDistance = pixelDelta.getPoint().getY() - maxY;
        if ((horizontalDistance < this.MAX_PIXEL_DISTANCE_THRESHOLD) && (verticalDistance < this.MAX_PIXEL_DISTANCE_THRESHOLD))
        {
            return true;
        }
        return false;
        }
    }
}

