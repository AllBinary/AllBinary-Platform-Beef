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

    public interface KeyboardActionScriptInputInterface : ProfileActionScriptInputInterface
    {
        int32 getDelayBetweenKeys();
        Object[] getKeyArray();
        bool isPress();
        bool isRelease();
        bool isNormal();
        void setPress(bool press);
        void setRelease(bool release);
        void setNormal();
        String getText();
        void setText(String text);
        void log();
    }
}

