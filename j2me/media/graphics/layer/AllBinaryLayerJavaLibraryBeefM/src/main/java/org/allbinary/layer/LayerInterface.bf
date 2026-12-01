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

    public interface LayerInterface : NamedInterface, PaintableInterface, GroupInterfaceCompositeInterface, PositionInterface
    {
        int32 getHeight();
        int32 getWidth();
        int32 getHalfHeight();
        int32 getHalfWidth();
        int32 getXP();
        int32 getYP();
        int32 getZP();
        int32 getX2();
        int32 getY2();
        int32 getZ2();
        bool isVisible();
        void moveDXYZ(int32 dx, int32 dy, int32 dz);
        void setVisible(bool visible);
        bool implmentsTickableInterface();
        bool implmentsCollidableInterface();
        bool implmentsGameInputInterface();
        bool implmentsArtificialIntelligenceCompositeInterface();
        int32 getType();
    }
}

