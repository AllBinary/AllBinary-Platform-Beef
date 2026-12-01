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

    public class HighScores : HighScoresInterface
    {
        public BasicArrayList orderedHighScoresList;
        public String name;
        public String heading;
        public String columnOneHeading;
        public String columnTwoHeading;

        public void jfields_HighScores()
        {
            this.orderedHighScoresList = new BasicArrayListD();
            this.columnOneHeading = "Name";
        }
    

        public this(String name, String heading, String columnTwoHeading)
        {
            this.jfields_HighScores();
        this.name = name;
        this.heading = heading;
        this.columnTwoHeading = columnTwoHeading;
        }
    

        public virtual void setList(BasicArrayList orderedHighScoresList)
        {
        this.orderedHighScoresList = orderedHighScoresList;
        }
    

        public virtual BasicArrayList getList()
        {
        return this.orderedHighScoresList;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual int32 getTotal()
        {
        return this.getList().size();
        }
    

        public virtual void addHighScore(HighScore newHighScore)
        {
        this.orderedHighScoresList.add(newHighScore);
        }
    

        public virtual String getHeading()
        {
        return this.heading;
        }
    

        public virtual String getColumnOneHeading()
        {
        return this.columnOneHeading;
        }
    

        public virtual String getColumnTwoHeading()
        {
        return this.columnTwoHeading;
        }
    

        public virtual bool isBestScore(HighScore newHighScore)
        {
        return false;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("HighScores: ");
        stringBuffer.append_(this.heading);
        stringBuffer.append_(CommonSeps.getInstance().SPACE);
        stringBuffer.append_(CommonLabels.getInstance().TOTAL_LABEL);
        stringBuffer.appendint(this.orderedHighScoresList.size());
        return JR.toString(stringBuffer);
        }
    }
}

