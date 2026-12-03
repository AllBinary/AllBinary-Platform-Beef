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

    public class InputPersistance : BasicPersitance
    {
        public HashtableUtil hashtableUtil;

        public void jfields_InputPersistance()
        {
            this.hashtableUtil = HashtableUtil.getInstance();
        }
    

        public this(String name) : base(name)
        {
            this.jfields_InputPersistance();
        
        }
    

        public virtual void loadAll(AbeClientInformationInterface abeClientInformation)
        {
        RecordStore recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
        RecordEnumeration recordEnum = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true);
        ABHashtable hashtable = null;
        StringMaker stringBuffer = new StringMaker();
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        int32 id = 0;
        while (recordEnum.hasNextElement())
        {
            id = recordEnum.nextRecordId();
            stringBuffer.delete_(0, stringBuffer.length());
            this.logUtil.putF(JR.toString(stringBuffer.append_(this.persistanceStrings.LOADING_ID).appendint(id)), this, this.persistanceStrings.LOAD_ALL);
            hashtable = StdUtil.getInstance().createHashtable();
            this.valueList.add(hashtable);
            this.idList.add(smallIntegerSingletonFactory.getAt(id));
        }
        recordStore.closeRecordStore();
        }
    

        public virtual void save(AbeClientInformationInterface abeClientInformation, ABHashtable hashtable)
        {
        PreLogUtil.put(JR.toString(new StringMaker().append_(this.persistanceStrings.NOT_SAVING).append_(StringUtil.getInstance().toString(hashtable))), this, this.commonStrings.SAVE);
        RecordStore recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
        Input gameActionInput = null;
        BasicArrayList list = null;
        Input input = null;
        Object[] inputObjectArray = this.hashtableUtil.getKeysAsArray(hashtable);
        int32 size = ((int32)inputObjectArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            gameActionInput = ((Input)(Object)(inputObjectArray[index]));
            list = ((BasicArrayList)(Object)(hashtable.get(inputObjectArray[index])));
            for (int32 index2 = 0; index2 < list.size(); index2++)
            {
                input = ((Input)(Object)(list.get(index2)));
            }
        }
        recordStore.closeRecordStore();
        }
    }
}

