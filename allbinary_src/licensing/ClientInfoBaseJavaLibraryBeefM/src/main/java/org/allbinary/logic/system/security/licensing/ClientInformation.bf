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

    public class ClientInformation : AbeClientInformationInterface
    {
        public GenericOperatingSystem operatingSystemInterface;
        public TsUtil tsUtil;
        public String name;
        public String shortName;
        public String version;
        public String specialName;
        public bool hardSale;
        public String licenseId;
        public BasicArrayList licenseServers;

        public void jfields_ClientInformation()
        {
            this.operatingSystemInterface = NoOperatingSystem.NO_OPERATING_SYSTEM;
            this.tsUtil = TsUtil.getInstance();
            this.hardSale = true;
            this.licenseId = StringUtil.getInstance().EMPTY_STRING;
            this.licenseServers = BasicArrayListUtil.getInstance().getImmutableInstance();
        }
    

        public this(String name, String version, String specialName, String shortName)
        {
            this.jfields_ClientInformation();
        this.name = name;
        this.version = version;
        this.specialName = specialName;
        this.shortName = JR.toString(new StringMaker().append_(shortName).append_(CommonSeps.getInstance().UNDERSCORE).append_(version));
        this.init();
        }
    

        public virtual void init()
        {
        }
    

        public virtual GenericOperatingSystem getOperatingSystemInterface()
        {
        return this.operatingSystemInterface;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual String getSpecialName()
        {
        return this.specialName;
        }
    

        public virtual String getVersion()
        {
        return this.version;
        }
    

        public virtual String getLicenseId()
        {
        return this.licenseId;
        }
    

        public virtual BasicArrayList getLicenseServers()
        {
        return this.licenseServers;
        }
    

        public virtual String getLicenseServer(int32 index)
        {
        return ((String)(Object)(this.licenseServers.objectArray[index]));
        }
    

        public virtual int32 getNumberOfLicenseServers()
        {
        return this.licenseServers.size();
        }
    

        public virtual ABHashtable toHashtable()
        {
        AbeClientInformationData abeClientInformationData = AbeClientInformationData.getInstance();
        GenericOperatingSystem genericOperatingSystem = this.getOperatingSystemInterface();
        ABHashtable clientInfoHashtable = StdUtil.getInstance().createHashtable();
        clientInfoHashtable.put(abeClientInformationData.NAME, this.name);
        clientInfoHashtable.put(abeClientInformationData.VERSION, this.version);
        clientInfoHashtable.put(abeClientInformationData.SPECIALNAME, this.specialName);
        clientInfoHashtable.put(abeClientInformationData.LICENSEID, this.getLicenseId());
        clientInfoHashtable.put(abeClientInformationData.OSNAME, genericOperatingSystem.getName());
        clientInfoHashtable.put(abeClientInformationData.OSARCH, genericOperatingSystem.getArch());
        clientInfoHashtable.put(abeClientInformationData.OSVERSION, genericOperatingSystem.getVersion());
        clientInfoHashtable.put(abeClientInformationData.OS, JR.toString(genericOperatingSystem));
        HardwareInterface hardwareInterface = SystemHardwareFactory.getInstance().getInstance(genericOperatingSystem);
        String hardwareString = JR.toString(hardwareInterface);
        clientInfoHashtable.put(abeClientInformationData.HARDWARE, hardwareString);
        return clientInfoHashtable;
        }
    

        public virtual bool isSameId(String alicenseId)
        {
        if (this.tsUtil.compareTo(this.getLicenseId(), alicenseId) == 0)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual bool isLargerOrDifferentServerList(BasicArrayList list)
        {
        int32 size = list.size() - 1;
        int32 currentSize = this.licenseServers.size() - 1;
        if (size > currentSize)
        {
            return true;
        }
        for (int32 index = size; index >= 0; index--)
        {
            String newServerName = ((String)(Object)(list.objectArray[index]));
            for (int32 index2 = currentSize; index2 >= 0; index2--)
            {
                String nextOldServerName = ((String)(Object)(this.licenseServers.objectArray[index]));
                if (this.tsUtil.compareTo(newServerName, nextOldServerName) != 0)
                {
                    return true;
                }
            }
        }
        return false;
        }
    

        public virtual void setHardSale(bool hardSale)
        {
        this.hardSale = hardSale;
        }
    

        public virtual bool isHardSale()
        {
        return this.hardSale;
        }
    

        public virtual void setOperatingSystemInterface(GenericOperatingSystem operatingSystemInterface)
        {
        this.operatingSystemInterface = operatingSystemInterface;
        }
    

        public virtual void setLicenseId(String licenseId)
        {
        this.licenseId = licenseId;
        }
    

        public virtual void setLicenseServers(BasicArrayList licenseServers)
        {
        this.licenseServers = licenseServers;
        }
    

        public virtual String toShortString()
        {
        return this.shortName;
        }
    }
}

