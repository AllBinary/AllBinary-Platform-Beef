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

    public class ScoreComparator : RecordComparator
    {
        public LogUtil logUtil;
        public bool isHighestBest;

        public void jfields_ScoreComparator()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(bool isHighestBest)
        {
            this.jfields_ScoreComparator();
        this.isHighestBest = isHighestBest;
        }
    

        public virtual int64 getBestScore()
        {
        return ((this.isHighestBest) ? (JLong.MAX_VALUE) : (0));
        }
    

        public virtual int32 compare(int8[] recordOne, int8[] recordTwo)
        {
        ByteArrayInputStream byteArrayInputStreamOne = new ByteArrayInputStream(recordOne);
        DataInputStream inputStreamOne = new DataInputStream(byteArrayInputStreamOne);
        ByteArrayInputStream byteArrayInputStreamTwo = new ByteArrayInputStream(recordTwo);
        DataInputStream inputStreamTwo = new DataInputStream(byteArrayInputStreamTwo);
        int64 scoreOne = 0;
        int64 scoreTwo = 0;
        {
            inputStreamOne.readUTF();
            inputStreamTwo.readUTF();
            scoreOne = inputStreamOne.readLong();
            scoreTwo = inputStreamTwo.readLong();
        }
        if (JR.jcatching)
        {
            JEOFException e = (JEOFException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "compare", e);
        }
        if (JR.jcatching)
        {
            JIOException e = (JIOException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "compare", e);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "compare", e);
        }
        if (this.isHighestBest)
        {
            return this.getHighTooLow(scoreOne, scoreTwo);
        }
        else
        {
            return this.getLowTooHigh(scoreOne, scoreTwo);
        }
        }
    

        public virtual int32 getHighTooLow(int64 scoreOne, int64 scoreTwo)
        {
        if (scoreOne > scoreTwo)
        {
            return RecordComparator.JStatic.PRECEDES;
        }
        else if (scoreOne < scoreTwo)
        {
            return RecordComparator.JStatic.FOLLOWS;
        }
        else
        {
            return RecordComparator.JStatic.EQUIVALENT;
        }
        }
    

        public virtual int32 getLowTooHigh(int64 scoreOne, int64 scoreTwo)
        {
        if (scoreOne < scoreTwo)
        {
            return RecordComparator.JStatic.PRECEDES;
        }
        else if (scoreOne > scoreTwo)
        {
            return RecordComparator.JStatic.FOLLOWS;
        }
        else
        {
            return RecordComparator.JStatic.EQUIVALENT;
        }
        }
    }
}

