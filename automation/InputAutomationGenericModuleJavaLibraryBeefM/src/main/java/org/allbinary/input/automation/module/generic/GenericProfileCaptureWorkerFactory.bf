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

    public class GenericProfileCaptureWorkerFactory
    {
    

        public this()
        {
        }
    

        public static CaptureWorkerInterface getInstance(GenericProfile genericProfile)
        {
        BasicArrayList vector = genericProfile.getGenericProfileDataWorkerTypeVector();
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            GenericProfileDataWorkerType genericProfileDataWorkerType = ((GenericProfileDataWorkerType)(Object)(vector.get(index)));
            if (JR.same(genericProfileDataWorkerType, GenericProfileDataWorkerType.SCREEN_CAPTURE))
            {
                return new ScreenCaptureImagesWorker();
            }
            else if (JR.same(genericProfileDataWorkerType, GenericProfileDataWorkerType.SAVED_CAPTURE))
            {
                return new SavedCaptureImagesWorker(((SavedCaptureGenericProfileDataWorkerType)(Object)(genericProfileDataWorkerType)));
            }
        }
        { JR.Throw(new JException("No CaptureWorkerInterface specified in GenericProfile")); return default; }
        }
    }
}

