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

    public class LicenseInitInfo
    {
        public String id;
        public BasicArrayList serverVector;

        public void jfields_LicenseInitInfo()
        {
            this.id = StringUtil.getInstance().EMPTY_STRING;
            this.serverVector = new BasicArrayListD();
        }
    

        public this()
        {
            this.jfields_LicenseInitInfo();
        }
    

        public virtual String getLicenseId()
        {
        return this.id;
        }
    

        public virtual String getServer(int32 index)
        {
        return ((String)(Object)(this.serverVector.objectArray[index]));
        }
    

        public virtual int32 getNumberOfServers()
        {
        return this.serverVector.size();
        }
    

        public virtual void setLicenseId(String value)
        {
        this.id = value;
        }
    

        public virtual void clearServers()
        {
        this.serverVector = new BasicArrayListD();
        }
    

        public virtual void setServer(String value, int32 index)
        {
        this.serverVector.addAt(index, value);
        }
    

        public virtual void addServer(String value)
        {
        this.serverVector.add(value);
        }
    

        public virtual BasicArrayList getServerList()
        {
        return this.serverVector;
        }
    

        public virtual void setServerList(BasicArrayList servers)
        {
        if (DebugFactory.getInstance() == NoDebug.getInstance())
        {
            this.serverVector = servers;
        }
        }
    }
}

