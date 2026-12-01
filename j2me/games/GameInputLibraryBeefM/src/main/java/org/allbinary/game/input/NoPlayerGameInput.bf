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

    public class NoPlayerGameInput : PlayerGameInput
    {
        public static NoPlayerGameInput SINGLETON;

        static this()
        {
            NoPlayerGameInput.SINGLETON = new NoPlayerGameInput();
        }
    

        public static NoPlayerGameInput getInstance()
        {
        return NoPlayerGameInput.SINGLETON;
        }
    

        public this() : base(new BasicArrayListD(), new BasicArrayListD(), -1)
        {
        
        }
    

        public override void onDownGameKeyEvent(GameKeyEvent gameKeyEvent)
        {
        }
    

        public override void onUpGameKeyEvent(GameKeyEvent gameKeyEvent)
        {
        }
    }
}

