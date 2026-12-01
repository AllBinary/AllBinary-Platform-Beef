// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class MidletActivityBase : Activity, GameFeatureListenerInterface, GameInitializedListenerInterface, SimpleProgressActivityInterface, KeyInputViewCompositeInterface, GenericMotionEventVerifyInterface
    {

        public this()
        {
        }
    

        public virtual void onGameFeatureChange(GameFeatureEvent gameFeatureEvent)
        {
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        }
    

        public virtual void onGameInitialized(GameInitializedEvent gameInitializedEvent)
        {
        }
    

        public virtual void onSetProgress(int32 value, String text)
        {
        }
    

        public virtual void onDismissProgress(int32[] animationSequence)
        {
        }
    

        public virtual void onShowProgress(bool indeterminate, int32[] animationSequence)
        {
        }
    

        public virtual View getRootView()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual View getView()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void setKeyInputView(View keyInputView)
        {
        }
    

        public virtual bool onGenericMotionEvent(MotionEvent event)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

