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

    public class GameStatisticsFactory : AndroidGameStatistics
    {
        public StringMaker stringBuffer;
        public static AndroidGameStatistics SINGLETON;

        static this()
        {
            GameStatisticsFactory.SINGLETON = new GameStatisticsFactory();
        }

        public this()
        {
            this.jfields_GameStatisticsFactory();
        }

        public void jfields_GameStatisticsFactory()
        {
            this.stringBuffer = new StringMaker();
        }
    

        public static AndroidGameStatistics getInstance()
        {
        return GameStatisticsFactory.SINGLETON;
        }
    

        public override void add(String string_)
        {
        if (this.stringBuffer.length() > 12000)
        {
            this.stringBuffer.delete_(0, this.stringBuffer.length());
            this.stringBuffer.append_("Old Stats Cleared");
        }
        this.stringBuffer.append_(string_);
        }
    

        public override String toString()
        {
        return JR.toString(new StringMaker().append_(base.toString()).append_(JR.toString(this.stringBuffer)));
        }
    }
}

