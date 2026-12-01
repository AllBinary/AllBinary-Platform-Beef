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

    public class HighScoreNamePersistanceSingleton
    {
        public LogUtil logUtil;
        public TsUtil tsUtil;
        public CommonStrings commonStrings;
        public PlatformRecordIdUtil platformRecordIdUtil;
        public String RECORD_ID;
        public String name;
        public BasicArrayList nameBasicArrayList;
        public static HighScoreNamePersistanceSingleton SINGLETON;

        static this()
        {
            HighScoreNamePersistanceSingleton.SINGLETON = new HighScoreNamePersistanceSingleton();
        }

        public this()
        {
            this.jfields_HighScoreNamePersistanceSingleton();
        }

        public void jfields_HighScoreNamePersistanceSingleton()
        {
            this.logUtil = LogUtil.getInstance();
            this.tsUtil = TsUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.platformRecordIdUtil = PlatformRecordIdUtil.getInstance();
            this.RECORD_ID = "_SN";
            this.name = StringUtil.getInstance().EMPTY_STRING;
            this.nameBasicArrayList = new BasicArrayListD();
        }
    

        public static HighScoreNamePersistanceSingleton getInstance()
        {
        return HighScoreNamePersistanceSingleton.SINGLETON;
        }
    

        public virtual void clear()
        {
        this.name = StringUtil.getInstance().EMPTY_STRING;
        }
    

        public virtual void deleteAll(AbeClientInformationInterface abeClientInformation, GameInfo gameInfo)
        {
        int32 size = this.nameBasicArrayList.size();
        for (int32 index = 0; index < size; index++)
        {
            Object integer = ((Object)(this.nameBasicArrayList.objectArray[index]));
            this.delete_(abeClientInformation, gameInfo, JR.intValue(integer));
        }
        this.clear();
        }
    

        public String getRecordId(AbeClientInformationInterface abeClientInformation)
        {
        return this.platformRecordIdUtil.getRecordId(abeClientInformation, this.RECORD_ID);
        }
    

        public virtual void delete_(AbeClientInformationInterface abeClientInformation, GameInfo gameInfo, int32 deleteId)
        {
        RecordStore recordStore = NullRecordStore.NULL_RECORD_STORE;
        {
            defer
            {
            if (recordStore != null)
            {
                PreLogUtil.put("Closing RecordStore", this, this.commonStrings.delete_);
                recordStore.closeRecordStore();
            }
            }
            this.logUtil.putF(JR.toString(new StringMaker().append_("Deleting: ").appendint(deleteId)), this, this.commonStrings.delete_);
            recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
            recordStore.deleteRecord(deleteId);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return; }
        }
        }
    

        public virtual BasicArrayList getIds()
        {
        return this.nameBasicArrayList;
        }
    

        public virtual String load(AbeClientInformationInterface abeClientInformation, GameInfo gameInfo)
        {
        RecordStore recordStore = NullRecordStore.NULL_RECORD_STORE;
        {
            defer
            {
            {
                if (recordStore != null)
                {
                    PreLogUtil.put("Closing RecordStore", this, this.commonStrings.LOAD);
                    recordStore.closeRecordStore();
                }
            }
            if (JR.jcatching)
            {
                RecordStoreException e = (RecordStoreException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.LOAD, e);
            }
            }
            if (JR.sameString(this.name, StringUtil.getInstance().EMPTY_STRING))
            {
                String LOADING_ID = "Loading id: ";
                recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
                RecordEnumeration recordEnum = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true);
                SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
                int8[] recordAsBytes = null;
                ByteArrayInputStream byteArrayInputStream = null;
                DataInputStream inputStream = null;
                while (recordEnum.hasNextElement())
                {
                    int32 id = recordEnum.nextRecordId();
                    this.logUtil.putF(JR.toString(new StringMaker().append_(LOADING_ID).appendint(id)), this, this.commonStrings.LOAD);
                    recordAsBytes = this.tsUtil.getRecord(recordStore, id);
                    byteArrayInputStream = new ByteArrayInputStream(recordAsBytes);
                    inputStream = new DataInputStream(byteArrayInputStream);
                    while (inputStream.available() > 0)
                    {
                        this.name = inputStream.readUTF();
                    }
                    this.nameBasicArrayList.add(smallIntegerSingletonFactory.getAt(id));
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.save(abeClientInformation, gameInfo, this.name);
            this.logUtil.putF(JR.toString(new StringMaker().append_(this.commonStrings.EXCEPTION_LABEL).append_(ExceptionUtil.getInstance().getStackTrace(e))), this, this.commonStrings.LOAD);
        }
        return this.name;
        }
    

        public virtual void save(AbeClientInformationInterface abeClientInformation, GameInfo gameInfo, String name)
        {
        RecordStore recordStore = NullRecordStore.NULL_RECORD_STORE;
        {
            defer
            {
            {
                if (recordStore != null)
                {
                    PreLogUtil.put("Closing RecordStore", this, this.commonStrings.SAVE);
                    recordStore.closeRecordStore();
                }
            }
            if (JR.jcatching)
            {
                RecordStoreException e = (RecordStoreException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e);
            }
            }
            this.logUtil.putF(JR.toString(new StringMaker().append_("Saving: ").append_(name)), this, this.commonStrings.SAVE);
            recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            DataOutputStream outputStream = new DataOutputStream(byteArrayOutputStream);
            outputStream.writeUTF(name);
            int8[] savedGameBytes = byteArrayOutputStream.toByteArray();
            recordStore.addRecord(savedGameBytes, 0, ((int32)savedGameBytes.Count));
            this.name = name;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e);
        }
        }
    }
}

