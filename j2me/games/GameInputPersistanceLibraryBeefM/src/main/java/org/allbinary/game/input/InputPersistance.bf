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
        public TsUtil tsUtil;
        public HashtableUtil hashtableUtil;

        public void jfields_InputPersistance()
        {
            this.tsUtil = TsUtil.getInstance();
            this.hashtableUtil = HashtableUtil.getInstance();
        }
    

        public this(String name) : base(name)
        {
            this.jfields_InputPersistance();
        
        }
    

        public virtual void loadAll(AbeClientInformationInterface abeClientInformation)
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
            int64 gameActionInputId = 0L;
            int64 inputId = 0L;
            Input gameActionInput = null;
            Input input = null;
            ABHashtable hashtable = null;
            GameKeyMappingFactory gameKeyFactory = GameKeyMappingFactory.getInstance();
            StringMaker stringBuffer = new StringMaker();
            InputFactory inputFactory = InputFactory.getInstance();
            SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
            StdUtil stdUtil = StdUtil.getInstance();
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
                    hashtable = stdUtil.createHashtable();
                    int32 value = 0;
                    while (inputStream.available() > 0)
                    {
                        String gameActionInputIdAsString = inputStream.readUTF();
                        value = JInteger.parseInt(gameActionInputIdAsString);
                        gameActionInputId = ((int64)(value));
                        inputStream.readUTF();
                        value = JInteger.parseInt(inputStream.readUTF());
                        inputId = ((int64)(value));
                        gameActionInput = gameKeyFactory.getGameKey(((int32)(gameActionInputId)));
                        input = inputFactory.getInstanceById(((int32)(inputId)));
                        if ((JR.same(input, inputFactory.NO_INPUT)) || (gameActionInput == null))
                        {
                            stringBuffer.delete_(0, stringBuffer.length());
                            if (JR.same(input, inputFactory.NO_INPUT))
                            {
                                stringBuffer.append_(this.persistanceStrings.ERROR_LOADING_ID);
                                stringBuffer.appendlong(inputId);
                                stringBuffer.append_(this.persistanceStrings.GAME_ACTION_INPUT);
                                stringBuffer.appendlong(gameActionInputId);
                                PreLogUtil.put(JR.toString(stringBuffer), this, this.persistanceStrings.LOAD_ALL);
                            }
                            if (gameActionInput == null)
                            {
                                stringBuffer.delete_(0, stringBuffer.length());
                                stringBuffer.append_(this.persistanceStrings.ERROR_LOADING);
                                stringBuffer.appendlong(gameActionInputId);
                                stringBuffer.append_(this.persistanceStrings.ID);
                                stringBuffer.appendlong(inputId);
                                PreLogUtil.put(JR.toString(stringBuffer), this, this.persistanceStrings.LOAD_ALL);
                            }
                        }
                        else
                        {
                        }
                        hashtable.put(input, gameActionInput);
                    }
                    this.valueList.add(hashtable);
                    this.idList.add(smallIntegerSingletonFactory.getAt(id));
                }
                else
                {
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
            StringMaker stringBuffer = new StringMaker();
            PreLogUtil.put(JR.toString(stringBuffer.append_(this.persistanceStrings.SAVING).append_(StringUtil.getInstance().toString(hashtable))), this, this.commonStrings.SAVE);
            recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            DataOutputStream outputStream = new DataOutputStream(byteArrayOutputStream);
            Input gameActionInput = null;
            BasicArrayList list = null;
            Input input = null;
            int8[] savedGameBytes = null;
            CommonSeps commonSeps = CommonSeps.getInstance();
            SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
            Object[] inputObjectArray = this.hashtableUtil.getKeysAsArray(hashtable);
            int32 size = ((int32)inputObjectArray.Count);
            for (int32 index = 0; index < size; index++)
            {
                gameActionInput = ((Input)(Object)(inputObjectArray[index]));
                list = ((BasicArrayList)(Object)(hashtable.get(((Object)(inputObjectArray[index])))));
                for (int32 index2 = 0; index2 < list.size(); index2++)
                {
                    String gameActionInputIdAsString = JR.toString(smallIntegerSingletonFactory.getAt(gameActionInput.getId()));
                    outputStream.writeUTF(gameActionInputIdAsString);
                    outputStream.writeUTF(commonSeps.EQUALS);
                    input = ((Input)(Object)(list.objectArray[index2]));
                    String inputIdAsString = JR.toString(smallIntegerSingletonFactory.getAt(input.getId()));
                    outputStream.writeUTF(inputIdAsString);
                }
            }
            savedGameBytes = byteArrayOutputStream.toByteArray();
            recordStore.addRecord(savedGameBytes, 0, ((int32)savedGameBytes.Count));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return; }
        }
        }
    }
}

