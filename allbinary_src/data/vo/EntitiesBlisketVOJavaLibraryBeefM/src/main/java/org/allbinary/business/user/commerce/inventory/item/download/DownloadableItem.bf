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

    public class DownloadableItem
    {
        public String id;
        public String basicItemId;
        public String enabled;
        public String system;
        public String platform;
        public String specialName;
        public String version;
        public String changes;
        public String licenseFile;
        public String file;
        public Object size;
        public Object validTime;
        public String retries;
    

        public this(String id)
        {
        String EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
        this.id = new ProductIdGenerator().getNext();
        this.basicItemId = id;
        this.enabled = EntryData.getInstance().YES;
        this.system = "Java";
        this.platform = "Android";
        this.specialName = EMPTY_STRING;
        this.version = EMPTY_STRING;
        this.changes = EMPTY_STRING;
        this.licenseFile = EMPTY_STRING;
        this.file = EMPTY_STRING;
        this.size = JLong.valueOf(0);
        this.validTime = JLong.valueOf(0);
        this.retries = EMPTY_STRING;
        }
    

        public this(HashMap hashMap)
        {
        this.id = ((String)(Object)(hashMap.get(DownloadItemData.ID)));
        this.basicItemId = ((String)(Object)(hashMap.get(BasicItemData.getInstance().ID)));
        this.enabled = ((String)(Object)(hashMap.get(EntryData.getInstance().ENABLE)));
        this.system = ((String)(Object)(hashMap.get(DownloadItemData.SYSTEM)));
        this.platform = ((String)(Object)(hashMap.get(DownloadItemData.PLATFORM)));
        this.specialName = ((String)(Object)(hashMap.get(DownloadItemData.SPECIAL_NAME)));
        this.version = ((String)(Object)(hashMap.get(DownloadItemData.VERSION)));
        this.changes = ((String)(Object)(hashMap.get(DownloadItemData.CHANGES)));
        this.licenseFile = ((String)(Object)(hashMap.get(DownloadItemData.LICENSE_FILE)));
        this.file = ((String)(Object)(hashMap.get(DownloadItemData.FILE)));
        String value = ((String)(Object)(hashMap.get(DownloadItemData.SIZE)));
        if (!(StringValidationUtil.getInstance().isEmpty(value)))
        {
            this.size = JLong.valueOf(value);
        }
        else
        {
            this.size = JR.boxLong(0);
        }
        String validTime = ((String)(Object)(hashMap.get(DownloadItemData.VALID_TIME)));
        if (!(StringValidationUtil.getInstance().isEmpty(validTime)))
        {
            this.validTime = JLong.valueOf(validTime);
        }
        else
        {
            String totalYears = ((String)(Object)(hashMap.get(DownloadItemData.VALID_TIME_YEARS)));
            String totalMonths = ((String)(Object)(hashMap.get(DownloadItemData.VALID_TIME_MONTHS)));
            String totalDays = ((String)(Object)(hashMap.get(DownloadItemData.VALID_TIME_DAYS)));
            String totalHours = ((String)(Object)(hashMap.get(DownloadItemData.VALID_TIME_HOURS)));
            String totalMinutes = ((String)(Object)(hashMap.get(DownloadItemData.VALID_TIME_MINUTES)));
            String totalSeconds = ((String)(Object)(hashMap.get(DownloadItemData.VALID_TIME_SECONDS)));
            int64 totalTime = TimeUtil.getInstance().getTotalTime(totalYears, totalMonths, totalDays, totalHours, totalMinutes, totalSeconds);
            this.validTime = JR.boxLong(totalTime);
        }
        this.retries = ((String)(Object)(hashMap.get(DownloadItemData.RETRIES)));
        }
    

        public virtual BasicArrayList toVector()
        {
        Calendar calendar = Calendar.getInstance();
        String time = JR.toString(JR.boxLong(calendar.getTimeInMillis()));
        BasicArrayList values = new BasicArrayListD();
        values.add(this.getId());
        values.add(this.basicItemId);
        values.add(this.enabled);
        values.add(this.getSpecialName());
        values.add(this.getVersion());
        values.add(this.getChanges());
        values.add(this.getSystem());
        values.add(this.getPlatform());
        values.add(this.getLicenseFile());
        values.add(this.getFile());
        values.add(JR.toString(this.getSize()));
        values.add(JR.toString(this.getValidTime()));
        values.add(this.getRetries());
        values.add(time);
        values.add(time);
        return values;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap values = StdUtil.getInstance().createHashMap();
        values.put(DownloadItemData.ID, this.getId());
        values.put(BasicItemData.getInstance().ID, this.basicItemId);
        values.put(EntryData.getInstance().ENABLE, this.enabled);
        values.put(DownloadItemData.SYSTEM, this.getSystem());
        values.put(DownloadItemData.PLATFORM, this.getPlatform());
        values.put(DownloadItemData.SPECIAL_NAME, this.getSpecialName());
        values.put(DownloadItemData.VERSION, this.getVersion());
        values.put(DownloadItemData.CHANGES, this.getChanges());
        values.put(DownloadItemData.LICENSE_FILE, this.getLicenseFile());
        values.put(DownloadItemData.FILE, this.getFile());
        values.put(DownloadItemData.SIZE, JR.toString(this.getSize()));
        values.put(DownloadItemData.VALID_TIME, JR.toString(this.getValidTime()));
        values.put(DownloadItemData.RETRIES, this.getRetries());
        Calendar calendar = Calendar.getInstance();
        String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
        values.put(EntryData.getInstance().LASTMODIFIED, time);
        return values;
        }
    

        public virtual String getId()
        {
        return this.id;
        }
    

        public virtual String getSystem()
        {
        return this.system;
        }
    

        public virtual String getPlatform()
        {
        return this.platform;
        }
    

        public virtual String getSpecialName()
        {
        return this.specialName;
        }
    

        public virtual String getVersion()
        {
        return this.version;
        }
    

        public virtual String getChanges()
        {
        return this.changes;
        }
    

        public virtual String getLicenseFile()
        {
        return this.licenseFile;
        }
    

        public virtual String getFile()
        {
        return this.file;
        }
    

        public virtual Object getSize()
        {
        return this.size;
        }
    

        public virtual Object getValidTime()
        {
        return this.validTime;
        }
    

        public virtual String getRetries()
        {
        return this.retries;
        }
    }
}

