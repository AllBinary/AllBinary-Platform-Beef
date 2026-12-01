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

    public class TestInputAutomationWorker
    {
        public ScreenCaptureImagesWorker captureWorker;
        public ImageComparisonWorker imageComparisonWorker;
        public MotionRectanglesWorker motionRectanglesWorker;
        public SaveImageComparisonWorker changedPixelsImageComparisonResultsWorker;
        public SaveMotionRectanglesResultsWorker saveMotionRectanglesAsImagesWorker;
        public TestInputForMotionRectanglesResultsWorker moveMouseToFirstMotionRectanglesResultsWorker;
    

        public this()
        {
        this.captureWorker = new ScreenCaptureImagesWorker();
        this.changedPixelsImageComparisonResultsWorker = new SaveImageComparisonWorker();
        this.saveMotionRectanglesAsImagesWorker = new SaveMotionRectanglesResultsWorker();
        this.moveMouseToFirstMotionRectanglesResultsWorker = new TestInputForMotionRectanglesResultsWorker();
        this.motionRectanglesWorker.addListenerInterface(this.saveMotionRectanglesAsImagesWorker);
        this.motionRectanglesWorker.addListenerInterface(this.moveMouseToFirstMotionRectanglesResultsWorker);
        this.imageComparisonWorker.addListenerInterface(this.changedPixelsImageComparisonResultsWorker);
        this.imageComparisonWorker.addListenerInterface(this.motionRectanglesWorker);
        this.captureWorker.addListenerInterface(this.imageComparisonWorker);
        }
    }
}

