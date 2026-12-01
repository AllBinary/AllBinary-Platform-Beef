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

    public class NullAllBinaryGameCanvas : AllBinaryGameCanvasInterface
    {
        public static NullAllBinaryGameCanvas NULL_ALLBINARY_GAME_CANVAS;

        static this()
        {
            NullAllBinaryGameCanvas.NULL_ALLBINARY_GAME_CANVAS = new NullAllBinaryGameCanvas();
        }

        public this()
        {
        }
    

        public virtual AllBinaryGameLayerManager getLayerManager()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void addCommand(Command cmd)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual int32 getHeight()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32 getWidth()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void removeCommand(Command cmd)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual void setCommandListener(CommandListener l)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    }
}

