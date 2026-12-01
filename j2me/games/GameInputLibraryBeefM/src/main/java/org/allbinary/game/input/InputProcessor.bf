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

    public class InputProcessor
    {
        public GameInputStrings gameInputStrings;

        public this()
        {
            this.jfields_InputProcessor();
        }

        public void jfields_InputProcessor()
        {
            this.gameInputStrings = GameInputStrings.getInstance();
        }
    

        public virtual void keyPressedByDevice(int32 keyCode, int32 deviceId)
        {
        }
    

        public virtual void keyReleasedByDevice(Canvas canvas, int32 keyCode, int32 deviceId)
        {
        }
    }
}

