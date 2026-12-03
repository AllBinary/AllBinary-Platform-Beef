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

    public class AndroidHardware : HardwareInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public BasicArrayList componentInterfaceVector;
        public String PROC_BUS_INPUT_DIRECTORY;
        public String DEVICES;
        public int32 MINHARDWARE;

        public void jfields_AndroidHardware()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.componentInterfaceVector = new BasicArrayListD();
            this.PROC_BUS_INPUT_DIRECTORY = "/proc/bus/input/";
            this.DEVICES = JR.cat(JR.str(this.PROC_BUS_INPUT_DIRECTORY), "devices/");
            this.MINHARDWARE = 3;
        }
    

        public this()
        {
            this.jfields_AndroidHardware();
        this.init(this.DEVICES);
        int32 size = this.componentInterfaceVector.size();
        if (size < this.MINHARDWARE)
        {
            { JR.Throw(new JException("Not Enough Data For A Valid License On Linux")); return; }
        }
        }
    

        public void init(String filePath)
        {
        Closeable lineNumberReader = NullCloseable.NULL_CLOSEABLE;
        {
            defer
            {
            if (lineNumberReader != null)
            {
                lineNumberReader.close();
            }
            }
            lineNumberReader = this.get(filePath);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(JR.cat("Hardware Data: ", JR.str(JR.toString(this))), this, this.commonStrings.INIT, e);
            { JR.Throw(e); return; }
        }
        }
    

        public LineNumberReader get(String filePath)
        {
        this.componentInterfaceVector = new BasicArrayListD();
        FileReader pciFile = new FileReader(filePath);
        LineNumberReader lineNumberReader = new LineNumberReader(pciFile);
        this.logUtil.putF("File Found", this, this.commonStrings.CONSTRUCTOR);
        String nextLine = lineNumberReader.readLine();
        while (nextLine != null)
        {
            nextLine = lineNumberReader.readLine();
            this.componentInterfaceVector.add(new UnknownHardware(nextLine));
        }
        return lineNumberReader;
        }
    

        public virtual HardwareComponentInterface getComponent(int32 index)
        {
        return ((HardwareComponentInterface)(Object)(this.componentInterfaceVector.get(index)));
        }
    

        public override String toString()
        {
        StringMaker stringBuilder = new StringMaker();
        int32 size = this.componentInterfaceVector.size();
        for (int32 index = 0; index < size; index++)
        {
            HardwareComponentInterface componentInterface = ((HardwareComponentInterface)(Object)(this.componentInterfaceVector.get(index)));
            stringBuilder.append_(JR.toString(componentInterface));
            stringBuilder.append_(CommonSeps.getInstance().NEW_LINE);
        }
        return JR.toString(stringBuilder);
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

