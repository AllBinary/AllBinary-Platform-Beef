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

    public class BasicMenuInputProcessor : PlayerGameInput, BaseMotionGestureEventListener
    {
        public BasicArrayList motionGestureEventList;
        public Canvas canvas;

        public void jfields_BasicMenuInputProcessor()
        {
            this.motionGestureEventList = new BasicArrayListD();
            this.canvas = NullCanvas.NULL_CANVAS;
        }
    

        public this(BasicArrayList gameKeyEventList, int32 playerInputId, Canvas gameCanvas) : base(gameKeyEventList, new BasicArrayListD(), playerInputId)
        {
            this.jfields_BasicMenuInputProcessor();
        
        this.canvas = gameCanvas;
        }
    

        public virtual void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
        {
        this.motionGestureEventList.add(motionGestureEvent);
        }
    

        public virtual void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent)
        {
        }
    

        public void setCanvas(MyCanvas canvas)
        {
        this.canvas = canvas;
        }
    

        public virtual MyCanvas getCanvas()
        {
        return ((MyCanvas)(Object)(this.canvas));
        }
    

        public virtual int32 processInputList()
        {
        return -1;
        }
    }
}

