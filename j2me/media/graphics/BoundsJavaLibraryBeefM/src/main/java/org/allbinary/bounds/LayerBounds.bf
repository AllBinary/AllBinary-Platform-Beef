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

    public class LayerBounds : BoundsChangeEventListener
    {
        public LogUtil logUtil;
        public Rectangle rectangle;

        public void jfields_LayerBounds()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(Rectangle rectangle)
        {
            this.jfields_LayerBounds();
        this.rectangle = rectangle;
        }
    

        public virtual Rectangle getRectangleP()
        {
        return this.rectangle;
        }
    

        public virtual void visit(BoundsVisitorInterface boundsVisitorInterface)
        {
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void onBoundsChangeEvent(BoundsChangeEvent boundsChangeEvent)
        {
        this.rectangle = boundsChangeEvent.getRectangle();
        }
    }
}

