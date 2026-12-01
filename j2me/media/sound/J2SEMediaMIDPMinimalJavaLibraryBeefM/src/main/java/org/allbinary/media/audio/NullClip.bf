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

    public class NullClip : Clip
    {
        public static NullJ2SEControl NULL_CONTROL;

        static this()
        {
            NullClip.NULL_CONTROL = new NullJ2SEControl(BooleanControl.Type.MUTE);
        }

        public this()
        {
        }
    

        public virtual void open(AudioFormat format, int8[] data, int32 offset, int32 bufferSize)
        {
        }
    

        public virtual void open(AudioInputStream stream)
        {
        }
    

        public virtual int32 getFrameLength()
        {
        return 0;
        }
    

        public virtual int64 getMicrosecondLength()
        {
        return 0;
        }
    

        public virtual void setFramePosition(int32 frames)
        {
        }
    

        public virtual void setMicrosecondPosition(int64 microseconds)
        {
        }
    

        public virtual void setLoopPoints(int32 start, int32 end)
        {
        }
    

        public virtual void loop(int32 count)
        {
        }
    

        public virtual void drain()
        {
        }
    

        public virtual void flush()
        {
        }
    

        public virtual void start()
        {
        }
    

        public virtual void stop()
        {
        }
    

        public virtual bool isRunning()
        {
        return false;
        }
    

        public virtual bool isActive()
        {
        return false;
        }
    

        public virtual AudioFormat getFormat()
        {
        return NullAudioFormat.NULL_AUDIO_FORMAT;
        }
    

        public virtual int32 getBufferSize()
        {
        return 0;
        }
    

        public virtual int32 available()
        {
        return 0;
        }
    

        public virtual int32 getFramePosition()
        {
        return 0;
        }
    

        public virtual int64 getLongFramePosition()
        {
        return 0L;
        }
    

        public virtual int64 getMicrosecondPosition()
        {
        return 0L;
        }
    

        public virtual float getLevel()
        {
        return 0.0f;
        }
    

        public virtual Info getLineInfo()
        {
        return new Info(JR.getClass(this), NullAudioFormat.NULL_AUDIO_FORMAT);
        }
    

        public virtual void open()
        {
        }
    

        public virtual void close()
        {
        }
    

        public virtual bool isOpen()
        {
        return false;
        }
    

        public virtual Control[] getControls()
        {
        return new Control[0];
        }
    

        public virtual bool isControlSupported(Type control)
        {
        return false;
        }
    

        public virtual Control getControl(Type control)
        {
        return NullClip.NULL_CONTROL;
        }
    

        public virtual void addLineListener(LineListener listener)
        {
        }
    

        public virtual void removeLineListener(LineListener listener)
        {
        }
    }
}

