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

    public class LinuxHardware : HardwareInterface
    {
    

        public this()
        {
        }
    

        public virtual MediaInterface getMultimedia(int32 index)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual BridgeInterface getBridge(int32 index)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual CpuInterface getCpu(int32 index)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual EthernetInterface getEthernet(int32 index)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual FireWireInterface getFireWire(int32 index)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual HardDriveControllerInterface getHardDriveController(int32 index)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual HardDriveInterface getHardDrive(int32 index)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual MachineAccessControlAddressInterface getMachineAccessControlAddress(int32 index)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual MonitorInterface getMonitor(int32 index)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual UsbInterface getUsb(int32 index)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual VideoInterface getVideo(int32 index)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual HardwareComponentInterface getComponent(int32 index)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public override String toString()
        {
        return StringUtil.getInstance().EMPTY_STRING;
        }
    

        public virtual bool compareTo(HardwareInterface hardwareInterface)
        {
        return true;
        }
    

        public virtual ABHashtable difference(HardwareInterface hardwareInterface)
        {
        return StdUtil.getInstance().NULL_TABLE;
        }
    

        public virtual bool isNextHardware(String nextLine)
        {
        return false;
        }
    }
}

