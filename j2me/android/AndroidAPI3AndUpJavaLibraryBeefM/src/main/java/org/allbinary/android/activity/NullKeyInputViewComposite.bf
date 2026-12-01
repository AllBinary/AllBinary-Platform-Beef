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

    public class NullKeyInputViewComposite : KeyInputViewCompositeInterface
    {
        public static NullKeyInputViewComposite NULL_KEY_INPUT_VIEW_COMPOSITE;

        static this()
        {
            NullKeyInputViewComposite.NULL_KEY_INPUT_VIEW_COMPOSITE = new NullKeyInputViewComposite();
        }

        public this()
        {
        }
    

        public virtual void setKeyInputView(View keyInputView)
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
    

        public virtual void runOnUiThread(Runnable action)
        {
        }
    }
}

