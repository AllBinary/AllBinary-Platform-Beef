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

    public class AnalogControllerConfigurationFactory
    {
        public int32 SCALE_FACTOR;
        public int32 SCALE_VALUE;
        public bool available;
        public AnalogControllerConfigurationEvent analogControllerConfigurationEvent;
        public static AnalogControllerConfigurationFactory instance;

        static this()
        {
            AnalogControllerConfigurationFactory.instance = new AnalogControllerConfigurationFactory();
        }

        public void jfields_AnalogControllerConfigurationFactory()
        {
            this.SCALE_FACTOR = ScaleFactorFactory.getInstance().DEFAULT_SCALE_FACTOR;
            this.SCALE_VALUE = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE;
            this.analogControllerConfigurationEvent = new AnalogControllerConfigurationEvent(this);
        }
    

        public static AnalogControllerConfigurationFactory getInstance()
        {
        return AnalogControllerConfigurationFactory.instance;
        }
    

        public this()
        {
            this.jfields_AnalogControllerConfigurationFactory();
        }
    

        public virtual bool isAvailable()
        {
        return this.available;
        }
    

        public virtual void setAvailable(bool available)
        {
        this.available = available;
        AnalogControllerConfigurationEventHandler.getInstance().fireEvent(this.analogControllerConfigurationEvent);
        }
    }
}

