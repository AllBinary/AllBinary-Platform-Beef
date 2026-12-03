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

    public class WindowsHardware : HardwareInterface
    {
        public BasicArrayList componentInterfaceVector;
        public BasicArrayList videoInterfaceVector;
        public BasicArrayList hardDriveControllerInterfaceVector;
        public BasicArrayList cpuInterfaceVector;
        public BasicArrayList usbInterfaceVector;
        public BasicArrayList ethernetInterfaceVector;
        public BasicArrayList multimediaInterfaceVector;
        public BasicArrayList fireWireInterfaceVector;
        public BasicArrayList bridgeInterfaceVector;
        public BasicArrayList hardDriveInterfaceVector;
        public BasicArrayList macInterfaceVector;
        public BasicArrayList monitorInterfaceVector;
        public String NAME;
        public int32 MINHARDWARE;
        public ComponentFactory componentFactory;

        public void jfields_WindowsHardware()
        {
            this.NAME = "Windows Hardware Profile";
            this.MINHARDWARE = 0;
            this.componentFactory = ComponentFactory.getInstance();
        }
    

        public this()
        {
            this.jfields_WindowsHardware();
        {
            this.componentInterfaceVector = new BasicArrayListD();
            this.videoInterfaceVector = new BasicArrayListD();
            this.hardDriveControllerInterfaceVector = new BasicArrayListD();
            this.cpuInterfaceVector = new BasicArrayListD();
            this.usbInterfaceVector = new BasicArrayListD();
            this.ethernetInterfaceVector = new BasicArrayListD();
            this.multimediaInterfaceVector = new BasicArrayListD();
            this.fireWireInterfaceVector = new BasicArrayListD();
            this.bridgeInterfaceVector = new BasicArrayListD();
            this.hardDriveInterfaceVector = new BasicArrayListD();
            this.macInterfaceVector = new BasicArrayListD();
            this.monitorInterfaceVector = new BasicArrayListD();
            if (this.componentInterfaceVector.size() < this.MINHARDWARE)
            {
                { JR.Throw(new JException("Not Enough Data For A Valid License On Windows")); return; }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return; }
        }
        }
    

        public String getComponentType(String component)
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
        else
        {
            return null;
        }
        }
    

        public virtual MediaInterface getMultimedia(int32 index)
        {
        return ((MediaInterface)(Object)(this.multimediaInterfaceVector.get(index)));
        }
    

        public virtual BridgeInterface getBridge(int32 index)
        {
        return ((BridgeInterface)(Object)(this.bridgeInterfaceVector.get(index)));
        }
    

        public virtual CpuInterface getCpu(int32 index)
        {
        return ((CpuInterface)(Object)(this.cpuInterfaceVector.get(index)));
        }
    

        public virtual EthernetInterface getEthernet(int32 index)
        {
        return ((EthernetInterface)(Object)(this.ethernetInterfaceVector.get(index)));
        }
    

        public virtual FireWireInterface getFireWire(int32 index)
        {
        return ((FireWireInterface)(Object)(this.fireWireInterfaceVector.get(index)));
        }
    

        public virtual HardDriveControllerInterface getHardDriveController(int32 index)
        {
        return ((HardDriveControllerInterface)(Object)(this.hardDriveControllerInterfaceVector.get(index)));
        }
    

        public virtual HardDriveInterface getHardDrive(int32 index)
        {
        return ((HardDriveInterface)(Object)(this.hardDriveInterfaceVector.get(index)));
        }
    

        public virtual MachineAccessControlAddressInterface getMachineAccessControlAddress(int32 index)
        {
        return ((MachineAccessControlAddressInterface)(Object)(this.macInterfaceVector.get(index)));
        }
    

        public virtual MonitorInterface getMonitor(int32 index)
        {
        return ((MonitorInterface)(Object)(this.monitorInterfaceVector.get(index)));
        }
    

        public virtual UsbInterface getUsb(int32 index)
        {
        return ((UsbInterface)(Object)(this.usbInterfaceVector.get(index)));
        }
    

        public virtual VideoInterface getVideo(int32 index)
        {
        return ((VideoInterface)(Object)(this.videoInterfaceVector.get(index)));
        }
    

        public virtual HardwareComponentInterface getComponent(int32 index)
        {
        return ((HardwareComponentInterface)(Object)(this.componentInterfaceVector.get(index)));
        }
    

        public override String toString()
        {
        StringMaker hardwareBuffer = new StringMaker();
        int32 size = this.componentInterfaceVector.size();
        for (int32 index = 0; index < size; index++)
        {
            HardwareComponentInterface componentInterface = ((HardwareComponentInterface)(Object)(this.componentInterfaceVector.get(index)));
            hardwareBuffer.append_(JR.toString(componentInterface));
            hardwareBuffer.append_(CommonSeps.getInstance().NEW_LINE);
        }
        return JR.toString(hardwareBuffer);
        }
    

        public virtual bool compareTo(HardwareInterface hardwareInterface)
        {
        return true;
        }
    

        public virtual ABHashtable difference(HardwareInterface hardwareInterface)
        {
        return StdUtil.getInstance().NULL_TABLE;
        }
    }
}

