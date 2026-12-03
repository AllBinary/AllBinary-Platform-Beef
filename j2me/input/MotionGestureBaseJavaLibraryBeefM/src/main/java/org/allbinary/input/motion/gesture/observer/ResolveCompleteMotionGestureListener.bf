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

    public class ResolveCompleteMotionGestureListener : CompleteMotionGestureListenerInterface
    {
        public LogUtil logUtil;

        public void jfields_ResolveCompleteMotionGestureListener()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_ResolveCompleteMotionGestureListener();
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF("MotionGesture to CompleteMotionGesture Reciever", this, commonStrings.CONSTRUCTOR);
        CompleteMotionGestureInputEventHandler.getInstance().addListener(new GameKeyFromMotionGestureEventListener());
        }
    

        public virtual void onMotionGestureCompleted(BasicArrayList list)
        {
        MotionGestureConfiguration configuration = MotionGestureConfigurationFactory.getInstance();
        BasicArrayList commandActionsList = configuration.getAssociateCommandActionsList();
        int32 size = commandActionsList.size();
        for (int32 index = size - 1; index >= 0; index--)
        {
            MotionGestureToMotionGestureActionAssociation association = ((MotionGestureToMotionGestureActionAssociation)(Object)(commandActionsList.objectArray[index]));
            if (association.isMotionGestureArrayEquals(list) == true)
            {
                GameKeyCompleteMotionGestureInputEvent completeMotionGestureInputEvent = ((GameKeyCompleteMotionGestureInputEvent)(Object)(association.getCommandAction()));
                CompleteMotionGestureInputEventHandler.getInstance().fireEvent(completeMotionGestureInputEvent);
                break;
            }
        }
        }
    }
}

