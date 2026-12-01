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

    public interface WorkAreaJPanelInterface : KeyListener
    {
        String getName();
        void deselect();
        void select();
        void changeZoom(int32 factor);
        void explodeAll();
        void autoRotate(int32 increments, int32 totalAngle);
        void autoExplode(int32 numberOfFrames, int32 explodeType);
        void autoMirror();
        void play();
        void stop();
        bool isPlaying();
        Document toDocument();
    }
}

