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

    public class PCComponentFactory
    {
        public LogUtil logUtil;
        public ComponentFactory componentFactory;
        public static PCComponentFactory instance;

        static this()
        {
            PCComponentFactory.instance = new PCComponentFactory();
        }

        public void jfields_PCComponentFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.componentFactory = ComponentFactory.getInstance();
        }
    

        public static PCComponentFactory getInstance()
        {
        return PCComponentFactory.instance;
        }
    

        public this()
        {
            this.jfields_PCComponentFactory();
        }
    

        public virtual HardwareComponentInterface getInstance(String component, String componentData)
        {
        {
            if (component != null)
            {
                if (JString.compareTo(component, JR.toString(this.componentFactory.ETHERNET)) == 0)
                {
                    return ((HardwareComponentInterface)(Object)(new Ethernet(componentData)));
                }
                else if (JString.compareTo(component, JR.toString(this.componentFactory.BRIDGE)) == 0)
                {
                    return ((HardwareComponentInterface)(Object)(new Bridge(componentData)));
                }
                else if (JString.compareTo(component, JR.toString(this.componentFactory.IDE)) == 0)
                {
                    return ((HardwareComponentInterface)(Object)(new HardDriveController(componentData)));
                }
                else if (JString.compareTo(component, JR.toString(this.componentFactory.MULTIMEDIA)) == 0)
                {
                    return ((HardwareComponentInterface)(Object)(new Media(componentData)));
                }
                else if (JString.compareTo(component, JR.toString(this.componentFactory.SCSI)) == 0)
                {
                    return ((HardwareComponentInterface)(Object)(new HardDriveController(componentData)));
                }
                else if (JString.compareTo(component, JR.toString(this.componentFactory.USB)) == 0)
                {
                    return ((HardwareComponentInterface)(Object)(new Usb(componentData)));
                }
                else if (JString.compareTo(component, JR.toString(this.componentFactory.VGA)) == 0)
                {
                    return ((HardwareComponentInterface)(Object)(new Video(componentData)));
                }
                else if (JString.compareTo(component, JR.toString(this.componentFactory.PCI)) == 0)
                {
                    return ((HardwareComponentInterface)(Object)(new PCI(componentData)));
                }
            }
            return ((HardwareComponentInterface)(Object)(new Unknown(componentData)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR))
            {
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return new Unknown(commonStrings.EXCEPTION);
        }
        }
    

        public virtual String getComponentType(String component)
        {
        if (JString.indexOf(component, JR.toString(this.componentFactory.ETHERNET)) >= 0)
        {
            return JR.toString(this.componentFactory.ETHERNET);
        }
        else if (JString.indexOf(component, JR.toString(this.componentFactory.BRIDGE)) >= 0)
        {
            return JR.toString(this.componentFactory.BRIDGE);
        }
        else if (JString.indexOf(component, JR.toString(this.componentFactory.IDE)) >= 0)
        {
            return JR.toString(this.componentFactory.IDE);
        }
        else if (JString.indexOf(component, JR.toString(this.componentFactory.MULTIMEDIA)) >= 0)
        {
            return JR.toString(this.componentFactory.MULTIMEDIA);
        }
        else if (JString.indexOf(component, JR.toString(this.componentFactory.SCSI)) >= 0)
        {
            return JR.toString(this.componentFactory.SCSI);
        }
        else if (JString.indexOf(component, JR.toString(this.componentFactory.USB)) >= 0)
        {
            return JR.toString(this.componentFactory.USB);
        }
        else if (JString.indexOf(component, JR.toString(this.componentFactory.VGA)) >= 0)
        {
            return JR.toString(this.componentFactory.VGA);
        }
        else if (JString.compareTo(component, JR.toString(this.componentFactory.PCI)) == 0)
        {
            return JR.toString(this.componentFactory.PCI);
        }
        return JR.toString(this.componentFactory.UNKNOWN);
        }
    }
}

