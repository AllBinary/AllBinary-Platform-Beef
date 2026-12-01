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

    public class MultiplayerBehavior
    {
        public static MultiplayerBehavior NULL_MULTIPLAYER_BEHAVIOR;

        static this()
        {
            MultiplayerBehavior.NULL_MULTIPLAYER_BEHAVIOR = new MultiplayerBehavior(StringUtil.getInstance().EMPTY_STRING);
        }
    

        public this(String username)
        {
        }
    

        public virtual void startTick()
        {
        }
    

        public virtual void endTick()
        {
        }
    

        public virtual int64 getApproximateElapsed()
        {
        return 0;
        }
    }
}

