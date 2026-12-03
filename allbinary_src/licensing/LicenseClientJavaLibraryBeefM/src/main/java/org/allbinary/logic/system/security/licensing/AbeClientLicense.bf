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

    public class AbeClientLicense : AbeLicenseInterface
    {
        public ABHashtable hashtable;
        public String id;
        public BasicArrayList servers;
        public String special;
        public LicenseType licenseType;
    

        public this(ABHashtable hashtable)
        {
        this.hashtable = StdUtil.getInstance().createHashtable();
        AbeClientInformationData abeClientInformationData = AbeClientInformationData.getInstance();
        Object keyValue = hashtable.get(abeClientInformationData.KEY);
        if (keyValue != null)
        {
            if ((keyValue is String))
            {
                this.hashtable.put(abeClientInformationData.KEY, keyValue);
            }
        }
        this.id = ((String)(Object)(hashtable.get(abeClientInformationData.LICENSEID)));
        BasicArrayList vector = ((BasicArrayList)(Object)(hashtable.get(abeClientInformationData.LICENSESERVERS)));
        this.servers = new BasicArrayListD();
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            this.servers.add(vector.get(index));
        }
        StringUtil stringUtil = StringUtil.getInstance();
        this.setSpecial(stringUtil.getNonNull(((String)(Object)(hashtable.get(abeClientInformationData.SPECIAL)))));
        String licenseTypeString = stringUtil.getNonNull(((String)(Object)(hashtable.get(abeClientInformationData.LICENSE_TYPE))));
        this.licenseType = LicenseTypeFactory.getInstance().getInstance(licenseTypeString);
        }
    

        public static bool hasRequiredKeys(ABHashtable resultHashtable)
        {
        AbeClientInformationData abeClientInformationData = AbeClientInformationData.getInstance();
        if (((resultHashtable.containsKey(abeClientInformationData.LICENSEID) && resultHashtable.containsKey(abeClientInformationData.LICENSESERVERS)) && resultHashtable.containsKey(abeClientInformationData.KEY)) && resultHashtable.containsKey(abeClientInformationData.LICENSE_TYPE))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual bool hasKey()
        {
        return this.isValid();
        }
    

        public virtual String getKey(String keyName)
        {
        return ((String)(Object)(this.hashtable.get(keyName)));
        }
    

        public virtual String getLicenseId()
        {
        return this.id;
        }
    

        public virtual BasicArrayList getServers()
        {
        return this.servers;
        }
    

        public virtual bool isValid()
        {
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        if (!(stringValidationUtil.isEmpty(this.getKey(AbeClientInformationData.getInstance().KEY))))
        {
            return true;
        }
        return false;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        String BREAK = "<br/>";
        stringBuffer.append_("License Id: ");
        stringBuffer.append_(this.getLicenseId());
        stringBuffer.append_(BREAK);
        stringBuffer.append_("Is Valid: ");
        stringBuffer.appendboolean(this.isValid());
        stringBuffer.append_(BREAK);
        stringBuffer.append_("Keys: ");
        stringBuffer.append_(JR.toString(this.hashtable));
        stringBuffer.append_(BREAK);
        BasicArrayList serverVector = this.getServers();
        int32 size = serverVector.size();
        for (int32 index = 0; index < size; index++)
        {
            String nextServerString = ((String)(Object)(serverVector.get(index)));
            stringBuffer.append_("Server: ");
            stringBuffer.append_(nextServerString);
            stringBuffer.append_(BREAK);
        }
        return JR.toString(stringBuffer);
        }
    

        public void setSpecial(String special)
        {
        this.special = special;
        }
    

        public virtual String getSpecial()
        {
        return this.special;
        }
    

        public virtual LicenseType getLicenseType()
        {
        return this.licenseType;
        }
    }
}

