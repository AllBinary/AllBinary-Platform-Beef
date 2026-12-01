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

    public class AdvancedRTSProperties
    {
        public ShakeAnimationListener shakeListener;
        public AllBinaryVibrationME vibration;
        public int32 duration;
        public TickableInterface waypointBehaviorBase;
    

        public static AdvancedRTSProperties createPropertiesSimulated()
        {
        return new AdvancedRTSProperties(NoShakeAnimationListener.NO_SHAKE_ANIMATION_LISTENER, AllBinaryNoVibration.NO_VIBRATION, 0, new WaypointBehaviorBase());
        }
    

        public static AdvancedRTSProperties createProperties()
        {
        return new AdvancedRTSProperties(ShakeAnimationListenerFactory.getInstance(), AllBinaryVibration.getInstance(), GameConfigurationCentral.getInstance().VIBRATION.getValue().intValue() * 100, new WaypointBehaviorBase());
        }
    

        public this(ShakeAnimationListener shakeListener, AllBinaryVibrationME vibration, int32 duration, TickableInterface waypointBehaviorBase)
        {
        this.shakeListener = shakeListener;
        this.vibration = vibration;
        this.duration = duration;
        this.waypointBehaviorBase = waypointBehaviorBase;
        }
    }
}

