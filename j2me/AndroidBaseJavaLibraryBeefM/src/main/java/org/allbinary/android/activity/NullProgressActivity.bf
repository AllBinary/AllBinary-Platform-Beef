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

    public class NullProgressActivity : ProgressActivityInterface
    {
        public static NullProgressActivity NULL_PROGRESS_ACTIVITY;

        static this()
        {
            NullProgressActivity.NULL_PROGRESS_ACTIVITY = new NullProgressActivity();
        }

        public this()
        {
        }
    

        public virtual void runOnUiThread(Runnable action)
        {
        }
    

        public virtual void onDismissTitleProgressBar()
        {
        }
    

        public virtual void onShowTitleProgressBar(int32 value, bool indeterminate)
        {
        }
    

        public virtual void onTitleProgressBarSetProgress(int32 value)
        {
        }
    }
}

