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

    public class RemoteHighScores : HighScores
    {
        public LogUtil logUtil;
        public EnumerationUtil enumerationUtil;
        public AbeClientInformationInterface abeClientInformation;
        public SoftwareInformation softwareInformation;
        public Object ascending;
        public String ASCENDING;
        public static ABHashtable hashTable;

        static this()
        {
            RemoteHighScores.hashTable = StdUtil.getInstance().createHashtable();
        }

        public void jfields_RemoteHighScores()
        {
            this.logUtil = LogUtil.getInstance();
            this.enumerationUtil = EnumerationUtil.getInstance();
            this.ASCENDING = "ASCENDING";
        }
    

        public this(AbeClientInformationInterface abeClientInformation, SoftwareInformation softwareInformation, GameInfo gameInfo, String heading, String columnTwoHeading, Object ascending, bool preload) : base(JR.toString(gameInfo), heading, columnTwoHeading)
        {
            this.jfields_RemoteHighScores();
        
        this.abeClientInformation = abeClientInformation;
        this.softwareInformation = softwareInformation;
        this.setAscending(ascending);
        if (preload)
        {
            RemoteHighScoresProcessorFactory.getInstance().process(this, this.abeClientInformation, gameInfo);
        }
        }
    

        public static HighScores getInstance(AbeClientInformationInterface abeClientInformation, SoftwareInformation softwareInformation, GameInfo gameInfo, String heading, String columnTwoHeading, Object isAscending)
        {
        return RemoteHighScores.getInstancePreload(abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, isAscending, true);
        }
    

        public static HighScores getInstancePreload(AbeClientInformationInterface abeClientInformation, SoftwareInformation softwareInformation, GameInfo gameInfo, String heading, String columnTwoHeading, Object isAscending, bool preload)
        {
        LogUtil logUtil = LogUtil.getInstance();
        {
            HighScores highScores = ((HighScores)(Object)(RemoteHighScores.hashTable.get(gameInfo)));
            if (highScores == null)
            {
                highScores = new RemoteHighScores(abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, isAscending, preload);
                RemoteHighScores.hashTable.put(gameInfo, highScores);
            }
            return highScores;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, RemoteErrorHighScoresSingletonFactory.getInstance(), commonStrings.GET_INSTANCE, e);
            return RemoteErrorHighScoresSingletonFactory.getInstance();
        }
        }
    

        public override void addHighScore(HighScore newHighScore)
        {
        RemoteHighScoresSubmissionProcessorFactory.getInstance().process(this, this.abeClientInformation, newHighScore);
        }
    

        public virtual void update(ABHashtable hashtable)
        {
        this.getList().clear();
        BasicArrayList vector = ((BasicArrayList)(Object)(hashtable.get(((Object)(RemoteHighScoresData.getInstance().HIGH_SCORES)))));
        if (vector != null)
        {
            int32 size = vector.size();
            for (int32 index = 0; index < size; index++)
            {
                BasicArrayList highScoreVector = ((BasicArrayList)(Object)(vector.get(index)));
                String displayName = ((String)(Object)(highScoreVector.get(0)));
                String score = ((String)(Object)(highScoreVector.get(1)));
                int64 longScore = JLong.parseLong(score);
                HighScore highScore = new HighScore(-1, displayName, null, longScore);
                this.getList().add(highScore);
            }
        }
        else
        {
            String NEXT_ELEMENT = JR.toString(new StringMaker().append_(CommonLabels.getInstance().NEXT).append_("Element: "));
            CommonStrings commonStrings = CommonStrings.getInstance();
            Enumeration enumeration = hashtable.elements();
            Object nextElement = null;
            while (this.enumerationUtil.hasMoreElements(enumeration))
            {
                nextElement = this.enumerationUtil.nextElement(enumeration);
                this.logUtil.putF(JR.cat(JR.str(NEXT_ELEMENT), JR.str(nextElement)), this, commonStrings.PROCESS);
            }
        }
        }
    

        public void setAscending(Object ascending)
        {
        this.ascending = ascending;
        }
    

        public virtual Object getAscending()
        {
        return this.ascending;
        }
    

        public virtual SoftwareInformation getSoftwareInformation()
        {
        return this.softwareInformation;
        }
    }
}

