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

    public class BasicPersitance
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public PersistanceStrings persistanceStrings;
        public PlatformRecordIdUtil platformRecordIdUtil;
        public String recordId;
        public BasicArrayList valueList;
        public BasicArrayList idList;

        public void jfields_BasicPersitance()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.persistanceStrings = PersistanceStrings.getInstance();
            this.platformRecordIdUtil = PlatformRecordIdUtil.getInstance();
            this.valueList = new BasicArrayListD();
            this.idList = new BasicArrayListD();
        }
    

        public this(String recordId)
        {
            this.jfields_BasicPersitance();
        this.recordId = recordId;
        }
    

        public virtual void deleteRecoreStore(AbeClientInformationInterface abeClientInformation)
        {
        RecordStore.deleteRecordStore(this.getRecordId(abeClientInformation));
        }
    

        public virtual void deleteAll(AbeClientInformationInterface abeClientInformation)
        {
        int32 size = this.idList.size();
        for (int32 index = 0; index < size; index++)
        {
            Object integer = ((Object)(this.idList.objectArray[index]));
            this.delete_(abeClientInformation, JR.intValue(integer));
        }
        this.clear();
        }
    

        public virtual void delete_(AbeClientInformationInterface abeClientInformation, int32 deleteId)
        {
        RecordStore recordStore = NullRecordStore.NULL_RECORD_STORE;
        {
            defer
            {
            if (recordStore != null)
            {
                PreLogUtil.put(this.persistanceStrings.CLOSING_RECORDSTORE, this, this.commonStrings.delete_);
                recordStore.closeRecordStore();
            }
            }
            this.logUtil.putF(JR.toString(new StringMaker().append_(this.persistanceStrings.DELETING_WITH_ID).appendint(deleteId)), this, this.commonStrings.delete_);
            recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
            recordStore.deleteRecord(deleteId);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return; }
        }
        }
    

        public virtual String getRecordId(AbeClientInformationInterface abeClientInformation)
        {
        return this.platformRecordIdUtil.getRecordId(abeClientInformation, this.recordId);
        }
    

        public virtual BasicArrayList getList()
        {
        return this.valueList;
        }
    

        public virtual BasicArrayList getIds()
        {
        return this.idList;
        }
    

        public virtual void clear()
        {
        this.valueList.clear();
        this.idList.clear();
        }
    }
}

