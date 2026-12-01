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

    public class NullVehicleLayer : VehicleLayerInterface
    {
        public static NullVehicleLayer NULL_VEHICLE_LAYER;

        static this()
        {
            NullVehicleLayer.NULL_VEHICLE_LAYER = new NullVehicleLayer();
        }

        public this()
        {
        }
    

        public virtual String getName()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual Group[] getGroupInterface()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void setPosition(int32 x, int32 y, int32 z)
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
    

        public virtual int32 getHalfHeight()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32 getHalfWidth()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32 getXP()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32 getYP()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32 getZP()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32 getX2()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32 getY2()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32 getZ2()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool isVisible()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void moveDXYZ(int32 dx, int32 dy, int32 dz)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual void setVisible(bool visible)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual bool implmentsTickableInterface()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool implmentsCollidableInterface()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool implmentsGameInputInterface()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool implmentsArtificialIntelligenceCompositeInterface()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32 getType()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual VehicleProperties getVehicleProperties()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual BasicArrayList getGameKeyEventList()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual BasicDecimal getSpeedBasicDecimal()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool isReadyForExplosion()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual RotationAnimation getRotationAnimationInterface()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void setRotationAnimationInterface(RotationAnimation animationInterface)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual bool isDestroyed()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool isFinish()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32 getFinalPosition()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void handleFinish()
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual GeographicMapCellPositionTracking getGeographicMapCellPositionTracking()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual GeographicMapCellHistory[] getGeographicMapCellHistoryArray()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void setGeographicMapCellHistoryArray(GeographicMapCellHistory[] geographicMapCellHistory)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual void paint(Graphics graphics)
        {
        }
    

        public virtual void paintThreed(Graphics graphics)
        {
        }
    }
}

