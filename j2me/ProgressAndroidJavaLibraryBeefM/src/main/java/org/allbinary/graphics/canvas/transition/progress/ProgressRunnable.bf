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

    public class ProgressRunnable : ARunnable
    {
        public SimpleProgressActivityInterface midletActivity;
        public ProgressCanvas progressCanvas;
    

        public this(Activity midletActivity, ProgressCanvas progressCanvas)
        {
        MidletActivityBase midletActivity2 = ((MidletActivityBase)(Object)(midletActivity));
        this.midletActivity = ((SimpleProgressActivityInterface)(Object)(midletActivity2));
        this.progressCanvas = progressCanvas;
        }
    

        public override void run()
        {
        }
    }
}

