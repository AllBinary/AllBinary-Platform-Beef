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

    public class KeyValuePersistance : BasicPersitance
    {
        public TsUtil tsUtil;

        public void jfields_KeyValuePersistance()
        {
            this.tsUtil = TsUtil.getInstance();
        }
    

        public this(String recordId) : base(recordId)
        {
            this.jfields_KeyValuePersistance();
        
        }
    

        public virtual void loadAll(AbeClientInformationInterface abeClientInformation)
        {
        this.loadAllSize(abeClientInformation, 1);
        }
    

        public virtual void loadAllSize(AbeClientInformationInterface abeClientInformation, int32 size)
        {
        RecordStore recordStore = NullRecordStore.NULL_RECORD_STORE;
        {
            defer
            {
            if (recordStore != null)
            {
                PreLogUtil.put(this.persistanceStrings.CLOSING_RECORDSTORE, this, this.persistanceStrings.LOAD_ALL);
                recordStore.closeRecordStore();
            }
            }
            recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
            RecordEnumeration recordEnum = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true);
            ABHashtable hashtable = null;
            String name = null;
            String value = null;
            SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
            StringMaker stringBuffer = new StringMaker();
            int8[] recordAsBytes = null;
            ByteArrayInputStream byteArrayInputStream = null;
            DataInputStream inputStream = null;
            while (recordEnum.hasNextElement())
            {
                int32 id = recordEnum.nextRecordId();
                stringBuffer.delete_(0, stringBuffer.length());
                this.logUtil.putF(JR.toString(stringBuffer.append_(this.persistanceStrings.LOADING_ID).appendint(id)), this, this.persistanceStrings.LOAD_ALL);
                recordAsBytes = this.tsUtil.getRecord(recordStore, id);
                if (recordAsBytes != null)
                {
                    byteArrayInputStream = new ByteArrayInputStream(recordAsBytes);
                    inputStream = new DataInputStream(byteArrayInputStream);
                    hashtable = new ABHashtable();
                    for (int32 index = 0; index < size; index++)
                    {
                        name = inputStream.readUTF();
                        inputStream.readUTF();
                        value = inputStream.readUTF();
                        hashtable.put(name, value);
                    }
                    this.valueList.add(hashtable);
                    this.idList.add(smallIntegerSingletonFactory.getAt(id));
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return; }
        }
        }
    

        public virtual void save(AbeClientInformationInterface abeClientInformation, ABHashtable hashtable)
        {
        RecordStore recordStore = NullRecordStore.NULL_RECORD_STORE;
        {
            defer
            {
            if (recordStore != null)
            {
                PreLogUtil.put(this.persistanceStrings.CLOSING_RECORDSTORE, this, this.commonStrings.SAVE);
                recordStore.closeRecordStore();
            }
            }
            this.logUtil.putF(JR.toString(new StringMaker().append_(this.persistanceStrings.SAVING).append_(StringUtil.getInstance().toString(hashtable))), this, this.commonStrings.SAVE);
            recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            DataOutputStream outputStream = new DataOutputStream(byteArrayOutputStream);
            String value = null;
            CommonSeps commonSeps = CommonSeps.getInstance();
            Object[] objectArray = HashtableUtil.getInstance().getKeysAsArray(hashtable);
            Object anyType = null;
            int32 size = ((int32)objectArray.Count);
            for (int32 index = 0; index < size; index++)
            {
                outputStream.writeUTF(((String)(Object)(objectArray[index])));
                outputStream.writeUTF(commonSeps.EQUALS);
                anyType = ((Object)(objectArray[index]));
                value = ((String)(Object)(hashtable.get(anyType)));
                outputStream.writeUTF(value);
            }
            TsUtil tsUtil = TsUtil.getInstance();
            int8[] savedGameBytes = tsUtil.getByteArray(JR.toString(byteArrayOutputStream));
            recordStore.addRecord(savedGameBytes, 0, ((int32)savedGameBytes.Count));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return; }
        }
        }
    

        public virtual ABHashtable get(int32 index)
        {
        ABHashtable hashtable = ((ABHashtable)(Object)(this.valueList.objectArray[index]));
        return hashtable;
        }
    }
}

