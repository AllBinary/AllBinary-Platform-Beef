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

    public class RecordStoreHighScores : HighScores
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public PlatformRecordIdUtil platformRecordIdUtil;
        public TsUtil tsUtil;
        public String RECORD_ID;
        public int32 MAXHIGHSCORES;
        public GameInfo gameInfo;
        public AbeClientInformationInterface abeClientInformation;
        public RecordComparator recordComparatorInterface;
        public static ABHashtable hashTable;

        static this()
        {
            RecordStoreHighScores.hashTable = StdUtil.getInstance().createHashtable();
        }

        public void jfields_RecordStoreHighScores()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.platformRecordIdUtil = PlatformRecordIdUtil.getInstance();
            this.tsUtil = TsUtil.getInstance();
            this.RECORD_ID = "_HS";
            this.MAXHIGHSCORES = 100;
        }
    

        public this(AbeClientInformationInterface abeClientInformation, GameInfo gameInfo, String name, String heading, String columnTwoHeading, RecordComparator recordComparatorInterface) : base(name, heading, columnTwoHeading)
        {
            this.jfields_RecordStoreHighScores();
        
        this.abeClientInformation = abeClientInformation;
        this.gameInfo = gameInfo;
        this.recordComparatorInterface = recordComparatorInterface;
        this.load();
        }
    

        public static HighScores getInstance(AbeClientInformationInterface abeClientInformation, GameInfo gameInfo, String highScoreName, String heading, String columnTwoHeading, RecordComparator recordComparatorInterface)
        {
        Object highScoresCanBeNull = RecordStoreHighScores.hashTable.get(((Object)(highScoreName)));
        if (highScoresCanBeNull == null)
        {
            HighScores highScores = new RecordStoreHighScores(abeClientInformation, gameInfo, highScoreName, heading, columnTwoHeading, recordComparatorInterface);
            RecordStoreHighScores.hashTable.put(highScores.getName(), highScores);
            return highScores;
        }
        return ((HighScores)(Object)(highScoresCanBeNull));
        }
    

        public String getRecordId(AbeClientInformationInterface abeClientInformation)
        {
        return this.platformRecordIdUtil.getRecordId(abeClientInformation, JR.toString(new StringMaker().append_(CommonSeps.getInstance().UNDERSCORE).append_(this.getName()).append_(this.RECORD_ID)));
        }
    

        public override void addHighScore(HighScore newHighScore)
        {
        RecordStore recordStore = NullRecordStore.NULL_RECORD_STORE;
        {
            defer
            {
            {
                if (recordStore != null)
                {
                    PreLogUtil.put("Closing RecordStore", this, this.commonStrings.ADD);
                    recordStore.closeRecordStore();
                }
            }
            if (JR.jcatching)
            {
                RecordStoreException e = (RecordStoreException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
            }
            }
            this.logUtil.putF(JR.toString(new StringMaker().append_("Adding HighScore: ").appendlong(newHighScore.getScore())), this, this.commonStrings.ADD);
            if (this.isTooManyHighScores())
            {
                this.logUtil.putF("Removing Lowest Score", this, this.commonStrings.ADD);
                this.removeLowestHighScore();
            }
            recordStore = RecordStore.openRecordStore(this.getRecordId(this.abeClientInformation), true);
            int8[] highScoreBytes = newHighScore.getAsBytes();
            int32 recordId = recordStore.addRecord(highScoreBytes, 0, ((int32)highScoreBytes.Count));
            this.load();
        }
        if (JR.jcatching)
        {
            RecordStoreException e = (RecordStoreException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
        }
        if (JR.jcatching)
        {
            JIOException e = (JIOException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
        }
        }
    

        public void removeLowestHighScore()
        {
        RecordStore recordStore = NullRecordStore.NULL_RECORD_STORE;
        {
            defer
            {
            {
                if (recordStore != null)
                {
                    PreLogUtil.put("Closing RecordStore", this, "removeLowestHighScore");
                    recordStore.closeRecordStore();
                }
            }
            if (JR.jcatching)
            {
                RecordStoreException e = (RecordStoreException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "removeLowestHighScore", e);
            }
            }
            recordStore = RecordStore.openRecordStore(this.getRecordId(this.abeClientInformation), true);
            RecordEnumeration recordEnum = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true);
            ScoreComparator scoreComparator = (((ScoreComparator)(Object)(this.recordComparatorInterface)));
            HighScore bestHighScore = new HighScore(-1, "none", GameInfo.NONE, scoreComparator.getBestScore());
            int8[] recordAsBytes = null;
            ByteArrayInputStream byteArrayInputStream = null;
            DataInputStream inputStream = null;
            while (recordEnum.hasNextElement())
            {
                int32 id = recordEnum.nextRecordId();
                recordAsBytes = this.tsUtil.getRecord(recordStore, id);
                if (recordAsBytes != null)
                {
                    byteArrayInputStream = new ByteArrayInputStream(recordAsBytes);
                    inputStream = new DataInputStream(byteArrayInputStream);
                    String name = inputStream.readUTF();
                    int64 nextScore = inputStream.readLong();
                    HighScore nextCurrentHighScore = new HighScore(id, name, GameInfo.NONE, nextScore);
                    if (this.recordComparatorInterface.compare(nextCurrentHighScore.getAsBytes(), bestHighScore.getAsBytes()) == RecordComparator.JStatic.FOLLOWS)
                    {
                        bestHighScore = nextCurrentHighScore;
                    }
                }
            }
            if (bestHighScore.getId() != (-1))
            {
                this.logUtil.putF(JR.toString(new StringMaker().append_("Removing Lowest HighScore: ").appendlong(bestHighScore.getScore())), this, this.commonStrings.LOAD);
                recordStore.deleteRecord(bestHighScore.getId());
            }
        }
        if (JR.jcatching)
        {
            RecordStoreException e = (RecordStoreException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "removeLowestHighScore", e);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "removeLowestHighScore", e);
        }
        }
    

        public void load()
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
            recordStore = RecordStore.openRecordStore(this.getRecordId(this.abeClientInformation), true);
            this.setList(new BasicArrayListD());
            RecordEnumeration recordEnum = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true);
            int8[] recordAsBytes = null;
            ByteArrayInputStream byteArrayInputStream = null;
            DataInputStream inputStream = null;
            while (recordEnum.hasNextElement())
            {
                int32 id = recordEnum.nextRecordId();
                recordAsBytes = this.tsUtil.getRecord(recordStore, id);
                if (recordAsBytes != null)
                {
                    byteArrayInputStream = new ByteArrayInputStream(recordAsBytes);
                    inputStream = new DataInputStream(byteArrayInputStream);
                    {
                        String name = inputStream.readUTF();
                        int64 score = inputStream.readLong();
                        HighScore newHighScore = new HighScore(id, name, GameInfo.NONE, score);
                        BasicArrayList list = this.getList();
                        int32 size = list.size();
                        int32 lastIndex = size;
                        for (int32 index = 0; index < size; index++)
                        {
                            HighScore highScore = ((HighScore)(Object)(list.objectArray[index]));
                            if (this.recordComparatorInterface.compare(newHighScore.getAsBytes(), highScore.getAsBytes()) == RecordComparator.JStatic.PRECEDES)
                            {
                                lastIndex = index;
                                break;
                            }
                        }
                        list.addAt(lastIndex, newHighScore);
                    }
                    if (JR.jcatching)
                    {
                        JEOFException e = (JEOFException)(JR.jcaught);
                        this.logUtil.put("EOF", this, this.commonStrings.LOAD, e);
                        { JR.Throw(e); return; }
                    }
                }
            }
        }
        if (JR.jcatching)
        {
            RecordStoreNotFoundException e = (RecordStoreNotFoundException)(JR.jcaught);
            this.logUtil.put("No High Scores", this, this.commonStrings.LOAD, e);
        }
        if (JR.jcatching)
        {
            RecordStoreException e = (RecordStoreException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.UNKNOWN, this, this.commonStrings.LOAD, e);
        }
        if (JR.jcatching)
        {
            JIOException e = (JIOException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.UNKNOWN, this, this.commonStrings.LOAD, e);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.UNKNOWN, this, this.commonStrings.LOAD, e);
        }
        }
    

        public bool isTooManyHighScores()
        {
        if ((this.getList() != null) && (this.getList().size() < this.MAXHIGHSCORES))
        {
            return false;
        }
        else
        {
            this.logUtil.putF(JR.toString(new StringMaker().append_("HighScores RecordStore Max Reached: ").appendint(this.MAXHIGHSCORES)), this, "isTooManyHighScores");
            return true;
        }
        }
    

        public override bool isBestScore(HighScore newHighScore)
        {
        {
            if (!(this.isTooManyHighScores()))
            {
                this.logUtil.putF("Slot Available for a High Score", this, "isBestScore");
                return true;
            }
            else
            {
                BasicArrayList list = this.getList();
                int32 size = list.size();
                for (int32 index = 0; index < size; index++)
                {
                    HighScore highScore = ((HighScore)(Object)(list.objectArray[index]));
                    if (this.recordComparatorInterface.compare(newHighScore.getAsBytes(), highScore.getAsBytes()) == RecordComparator.JStatic.FOLLOWS)
                    {
                        this.logUtil.putF("Obtained a High Score", this, "isBestScore");
                        return true;
                    }
                }
            }
            this.logUtil.putF("Not a High Score", this, "isBestScore");
            return false;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
            { JR.Throw(e); return default; }
        }
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(base.toString());
        BasicArrayList list = this.getList();
        int32 size = list.size();
        for (int32 index = 0; index < size; index++)
        {
            HighScore highScore = ((HighScore)(Object)(list.objectArray[index]));
            stringBuffer.append_(highScore.getScoreString());
            stringBuffer.append_(CommonSeps.getInstance().COMMA_SEP);
        }
        return JR.toString(stringBuffer);
        }
    }
}

