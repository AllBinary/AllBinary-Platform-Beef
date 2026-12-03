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
        public LogUtil logUtil;
        public CommonStrings commonStrings;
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
        public const String PCIFILE = "/proc/pci";

        public void jfields_LinuxHardware()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.NAME = "Linux Hardware Profile";
            this.MINHARDWARE = 5;
        }
    

        public this(String path)
        {
            this.jfields_LinuxHardware();
        this.init(path);
        }
    

        public this()
        {
            this.jfields_LinuxHardware();
        this.init(LinuxHardware.PCIFILE);
        if (this.componentInterfaceVector.size() < this.MINHARDWARE)
        {
            { JR.Throw(new JException("Not Enough Data For A Valid License On Linux")); return; }
        }
        Cpu cpu = new Cpu();
        if (cpu != null)
        {
            this.cpuInterfaceVector.add(cpu);
            this.componentInterfaceVector.add(cpu);
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OS))
        {
            this.logUtil.putF(JR.cat("Hardware Data: ", JR.str(JR.toString(this))), this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public void init(String filePath)
        {
        LineNumberReader lineNumberReader = null;
        {
            this.init(lineNumberReader, filePath);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OS))
            {
                this.logUtil.put(JR.cat("Hardware Data: ", JR.str(JR.toString(this))), this, this.commonStrings.CONSTRUCTOR, e);
            }
            { JR.Throw(e); return; }
        }
        }
    

        public void init(LineNumberReader lineNumberReader, String filePath)
        {
            var lineNumberReader = lineNumberReader;
        {
            defer
            {
            if (lineNumberReader != null)
            {
                lineNumberReader.close();
            }
            }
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
            FileReader pciFile = new FileReader(filePath);
            lineNumberReader = new LineNumberReader(pciFile);
            if (lineNumberReader == null)
            {
                BasicArrayList fileVector = SubDirectory.getInstance().search(filePath, AbFile.createAbFile(FilePathData.getInstance().PATH_START));
                if (!(fileVector.isEmpty()))
                {
                    AbFile file = ((AbFile)(Object)(fileVector.get(0)));
                    lineNumberReader = new LineNumberReader(new FileReader(file.getPath()));
                }
                if (lineNumberReader == null)
                {
                    { JR.Throw(new JException("No Linux File Data")); return; }
                }
            }
            if (lineNumberReader != null)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OS))
                {
                    this.logUtil.putF("PCI File Found", this, this.commonStrings.CONSTRUCTOR);
                }
                String nextLine = lineNumberReader.readLine();
                while (nextLine != null)
                {
                    if (this.isNextHardware(nextLine))
                    {
                        break;
                    }
                    nextLine = lineNumberReader.readLine();
                }
                while (this.isNextHardware(nextLine))
                {
                    StringMaker componentData = new StringMaker();
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OS))
                    {
                        this.logUtil.putF(JR.cat("Found Hardware Device: ", JR.str(this.componentInterfaceVector.size())), this, this.commonStrings.CONSTRUCTOR);
                    }
                    componentData.append_(nextLine);
                    componentData.append_(CommonSeps.getInstance().NEW_LINE);
                    nextLine = lineNumberReader.readLine();
                    String componentType = PCComponentFactory.getInstance().getComponentType(nextLine);
                    while (true)
                    {
                        componentData.append_(nextLine);
                        componentData.append_(CommonSeps.getInstance().NEW_LINE);
                        nextLine = lineNumberReader.readLine();
                        if ((nextLine == null) || this.isNextHardware(nextLine))
                        {
                            break;
                        }
                    }
                    HardwareComponentInterface componentInterface = PCComponentFactory.getInstance().getInstance(componentType, JR.toString(componentData));
                    if (componentInterface != null)
                    {
                        this.componentInterfaceVector.add(componentInterface);
                    }
                }
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OS))
                {
                    this.logUtil.putF("Could not load PCI File", this, this.commonStrings.CONSTRUCTOR);
                }
            }
            lineNumberReader.close();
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
            hardwareBuffer.append_("Component ");
            hardwareBuffer.appendint(index);
            hardwareBuffer.append_(": \n");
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
    

        public virtual bool isNextHardware(String nextLine)
        {
        if (nextLine != null)
        {
            int32 index = JString.indexOf(nextLine, "Bus");
            if ((index >= 0) && (index < 4))
            {
                return true;
            }
        }
        return false;
        }
    }
}

