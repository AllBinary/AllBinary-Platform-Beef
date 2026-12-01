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

    public class GenericOperatingSystem : OperatingSystemInterface
    {
        public String osName;
        public String osArch;
        public String osVersion;
        public CharacterSet characterSet;
        public bool scalable;

        public void jfields_GenericOperatingSystem()
        {
            this.characterSet = new CharacterSet();
            this.scalable = false;
        }
    

        public this()
        {
            this.jfields_GenericOperatingSystem();
        SystemProperties systemProperties = SystemProperties.getInstance();
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        String EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
        if (stringValidationUtil.isEmpty(systemProperties.getName()))
        {
            this.osName = EMPTY_STRING;
        }
        else
        {
            this.osName = systemProperties.getName();
        }
        if (stringValidationUtil.isEmpty(systemProperties.getArch()))
        {
            this.osArch = EMPTY_STRING;
        }
        else
        {
            this.osArch = systemProperties.getArch();
        }
        if (stringValidationUtil.isEmpty(systemProperties.getVersion()))
        {
            this.osVersion = EMPTY_STRING;
        }
        else
        {
            this.osVersion = systemProperties.getVersion();
        }
        }
    

        public virtual String getName()
        {
        return this.osName;
        }
    

        public virtual String getVersion()
        {
        return this.osVersion;
        }
    

        public virtual String getArch()
        {
        return this.osArch;
        }
    

        public virtual CharacterSet getCharacterSet()
        {
        return this.characterSet;
        }
    

        public virtual bool isOverScan()
        {
        return false;
        }
    

        public virtual int32 getOverScanXPercent()
        {
        return 100;
        }
    

        public virtual int32 getOverScanYPercent()
        {
        return 100;
        }
    

        public virtual bool isScalable()
        {
        return this.scalable;
        }
    

        public virtual bool isAutoHide()
        {
        return false;
        }
    

        public override String toString()
        {
        String NEW_LINE = CommonSeps.getInstance().NEW_LINE;
        StringMaker osBuffer = new StringMaker();
        osBuffer.append_("Operating System Info: \n");
        osBuffer.append_(this.getName());
        osBuffer.append_(NEW_LINE);
        osBuffer.append_(this.getArch());
        osBuffer.append_(NEW_LINE);
        osBuffer.append_(this.getVersion());
        osBuffer.append_(NEW_LINE);
        osBuffer.append_(StringUtil.getInstance().toString(this.getCharacterSet()));
        osBuffer.append_(NEW_LINE);
        return JR.toString(osBuffer);
        }
    }
}

