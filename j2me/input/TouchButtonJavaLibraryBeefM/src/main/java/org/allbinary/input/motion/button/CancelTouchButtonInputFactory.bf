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

    public class CancelTouchButtonInputFactory
    {
        public TouchButtonInput[] cancelInputArray;
        public static Object instance;

        static this()
        {
            CancelTouchButtonInputFactory.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_CancelTouchButtonInputFactory()
        {
            this.cancelInputArray = new TouchButtonInput[InputFactory.getInstance().MAX];
        }
    

        public static CancelTouchButtonInputFactory getInstance()
        {
        if (JR.same(CancelTouchButtonInputFactory.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            CancelTouchButtonInputFactory.instance = new CancelTouchButtonInputFactory();
        }
        return ((CancelTouchButtonInputFactory)(Object)(CancelTouchButtonInputFactory.instance));
        }
    

        public this()
        {
            this.jfields_CancelTouchButtonInputFactory();
        BasicTouchInputFactory basicTouchInputFactory = BasicTouchInputFactory.getInstance();
        for (int32 index = ((int32)this.cancelInputArray.Count) - 1; index >= 0; index--)
        {
            this.cancelInputArray[index] = basicTouchInputFactory.NONE;
        }
        this.cancelInputArray[basicTouchInputFactory.UP.getSourceId()] = basicTouchInputFactory.DOWN;
        this.cancelInputArray[basicTouchInputFactory.DOWN.getSourceId()] = basicTouchInputFactory.UP;
        this.cancelInputArray[basicTouchInputFactory.LEFT.getSourceId()] = basicTouchInputFactory.RIGHT;
        this.cancelInputArray[basicTouchInputFactory.RIGHT.getSourceId()] = basicTouchInputFactory.LEFT;
        }
    

        public virtual TouchButtonInput getCancel(TouchButtonInput touchButtonInput)
        {
        return this.cancelInputArray[touchButtonInput.getSourceId()];
        }
    }
}

