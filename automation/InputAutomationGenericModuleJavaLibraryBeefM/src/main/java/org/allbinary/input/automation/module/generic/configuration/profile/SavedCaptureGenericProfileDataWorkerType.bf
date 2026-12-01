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

    public class SavedCaptureGenericProfileDataWorkerType : GenericProfileDataWorkerType
    {
        public String path;
        public int32 lastFrame;
        public static SavedCaptureGenericProfileDataWorkerType SAVED_CAPTURE;

        static this()
        {
            SavedCaptureGenericProfileDataWorkerType.SAVED_CAPTURE = new SavedCaptureGenericProfileDataWorkerType(JR.cat("Saved ", JR.str(InputImageType.CAPTURE.getName())), "c:\\share\\captures\\2\\", 100);
        }
    

        public this(String name, String path, int32 lastFrame) : base(name)
        {
        
        this.setPath(path);
        this.setLastFrame(lastFrame);
        }
    

        public virtual String getPath()
        {
        return this.path;
        }
    

        public virtual void setPath(String path)
        {
        this.path = path;
        }
    

        public virtual int32 getLastFrame()
        {
        return this.lastFrame;
        }
    

        public virtual void setLastFrame(int32 lastFrame)
        {
        this.lastFrame = lastFrame;
        }
    }
}

