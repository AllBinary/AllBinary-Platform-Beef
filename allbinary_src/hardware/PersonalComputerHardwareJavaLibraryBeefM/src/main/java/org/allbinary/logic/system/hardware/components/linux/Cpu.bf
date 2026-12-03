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

    public class Cpu : CpuInterface, HardwareComponentInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public String CPUFILE;
        public HashMap cpuHashMap;

        public void jfields_Cpu()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.CPUFILE = "/proc/cpuinfo";
        }
    

        public this(String filePath)
        {
            this.jfields_Cpu();
        this.init(filePath);
        }
    

        public this()
        {
            this.jfields_Cpu();
        this.init(this.CPUFILE);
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
                this.logUtil.put(JR.toString(new StringMaker().append_("Cpu Data: ").append_(JR.toString(this))), this, this.commonStrings.CONSTRUCTOR, e);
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
            FileReader fileReader = new FileReader(filePath);
            lineNumberReader = new LineNumberReader(fileReader);
            this.cpuHashMap = StdUtil.getInstance().createHashMap();
            if (lineNumberReader == null)
            {
                BasicArrayList fileVector = SubDirectory.getInstance().search(filePath, AbFile.createAbFile(FilePathData.getInstance().PATH_START));
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OS))
                {
                    this.logUtil.putF(JR.toString(new StringMaker().append_("Cpu File BasicArrayList Size: ").appendint(fileVector.size())), this, this.commonStrings.CONSTRUCTOR);
                }
                if (!(fileVector.isEmpty()))
                {
                    AbFile file = ((AbFile)(Object)(fileVector.get(0)));
                    lineNumberReader = new LineNumberReader(new FileReader(file.getPath()));
                }
            }
            if (lineNumberReader != null)
            {
                String nextLine = lineNumberReader.readLine();
                while (nextLine != null)
                {
                    int32 index = JString.indexOf(nextLine, ((char16)':'));
                    if (index >= 0)
                    {
                        String key = JString.substring(nextLine, 0, index);
                        int32 valueIndex = index + 1;
                        String value = JString.substring(nextLine, valueIndex, JString.length(nextLine));
                        if (JString.indexOf(key, JR.toString(CpuInfo.PROCESSOR)) >= 0)
                        {
                            this.cpuHashMap.put(CpuInfo.PROCESSOR, value);
                        }
                        if (JString.indexOf(key, JR.toString(CpuInfo.VENDORID)) >= 0)
                        {
                            this.cpuHashMap.put(CpuInfo.VENDORID, value);
                        }
                        if (JString.indexOf(key, JR.toString(CpuInfo.CPUFAMILY)) >= 0)
                        {
                            this.cpuHashMap.put(CpuInfo.CPUFAMILY, value);
                        }
                        if (JString.indexOf(key, JR.toString(CpuInfo.MODEL)) >= 0)
                        {
                            this.cpuHashMap.put(CpuInfo.MODEL, value);
                        }
                        if (JString.indexOf(key, JR.toString(CpuInfo.MODELNAME)) >= 0)
                        {
                            this.cpuHashMap.put(CpuInfo.MODELNAME, value);
                        }
                        if (JString.indexOf(key, JR.toString(CpuInfo.STEPPING)) >= 0)
                        {
                            this.cpuHashMap.put(CpuInfo.STEPPING, value);
                        }
                        if (JString.indexOf(key, JR.toString(CpuInfo.CPUMHZ)) >= 0)
                        {
                            this.cpuHashMap.put(CpuInfo.CPUMHZ, value);
                        }
                        if (JString.indexOf(key, JR.toString(CpuInfo.CACHESIZE)) >= 0)
                        {
                            this.cpuHashMap.put(CpuInfo.CACHESIZE, value);
                        }
                    }
                    nextLine = lineNumberReader.readLine();
                }
            }
        }
        }
    

        public virtual String getProcessor()
        {
        return ((String)(Object)(this.cpuHashMap.get(CpuInfo.PROCESSOR)));
        }
    

        public virtual String getVendorId()
        {
        return ((String)(Object)(this.cpuHashMap.get(CpuInfo.VENDORID)));
        }
    

        public virtual String getCpuFamily()
        {
        return ((String)(Object)(this.cpuHashMap.get(CpuInfo.CPUFAMILY)));
        }
    

        public virtual String getModel()
        {
        return ((String)(Object)(this.cpuHashMap.get(CpuInfo.MODEL)));
        }
    

        public virtual String getModelName()
        {
        return ((String)(Object)(this.cpuHashMap.get(CpuInfo.MODELNAME)));
        }
    

        public virtual String getStepping()
        {
        return ((String)(Object)(this.cpuHashMap.get(CpuInfo.STEPPING)));
        }
    

        public virtual String getCpuSpeed()
        {
        return ((String)(Object)(this.cpuHashMap.get(CpuInfo.CPUMHZ)));
        }
    

        public virtual String getCacheSize()
        {
        return ((String)(Object)(this.cpuHashMap.get(CpuInfo.CACHESIZE)));
        }
    

        public virtual bool compareTo(CpuInterface cpuInterface)
        {
        return true;
        }
    

        public virtual bool compareTo(HardwareComponentInterface componentInterface)
        {
        return true;
        }
    

        public override String toString()
        {
        CommonLabels commonLabels = CommonLabels.getInstance();
        CommonSeps commonSeps = CommonSeps.getInstance();
        StringMaker stringMaker = new StringMaker();
        stringMaker.append_(JR.toString(CpuInfo.PROCESSOR)).append_(commonLabels.COLON_SEP).append_(this.getProcessor());
        stringMaker.append_(commonSeps.NEW_LINE);
        stringMaker.append_(JR.toString(CpuInfo.VENDORID)).append_(commonLabels.COLON_SEP).append_(this.getVendorId());
        stringMaker.append_(commonSeps.NEW_LINE);
        stringMaker.append_(JR.toString(CpuInfo.CPUFAMILY)).append_(commonLabels.COLON_SEP).append_(this.getCpuFamily());
        stringMaker.append_(commonSeps.NEW_LINE);
        stringMaker.append_(JR.toString(CpuInfo.MODEL)).append_(commonLabels.COLON_SEP).append_(this.getModel());
        stringMaker.append_(commonSeps.NEW_LINE);
        stringMaker.append_(JR.toString(CpuInfo.MODELNAME)).append_(commonLabels.COLON_SEP).append_(this.getModelName());
        stringMaker.append_(commonSeps.NEW_LINE);
        stringMaker.append_(JR.toString(CpuInfo.STEPPING)).append_(commonLabels.COLON_SEP).append_(this.getStepping());
        stringMaker.append_(commonSeps.NEW_LINE);
        stringMaker.append_(JR.toString(CpuInfo.CPUMHZ)).append_(commonLabels.COLON_SEP).append_(this.getCpuSpeed());
        stringMaker.append_(commonSeps.NEW_LINE);
        stringMaker.append_(JR.toString(CpuInfo.CACHESIZE)).append_(commonLabels.COLON_SEP).append_(this.getCacheSize());
        return JR.toString(stringMaker);
        }
    }
}

