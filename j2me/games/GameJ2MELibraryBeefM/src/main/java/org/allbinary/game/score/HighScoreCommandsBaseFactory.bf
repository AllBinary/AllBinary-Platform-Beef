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

    public class HighScoreCommandsBaseFactory
    {
        public LogUtil logUtil;
        public Command[] HIGH_SCORE_COMMANDS;

        public void jfields_HighScoreCommandsBaseFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(Command[] HIGH_SCORE_COMMANDS)
        {
            this.jfields_HighScoreCommandsBaseFactory();
        this.HIGH_SCORE_COMMANDS = HIGH_SCORE_COMMANDS;
        }
    

        public virtual bool isHighScoreCommand(Command command)
        {
        for (int32 index = ((int32)this.HIGH_SCORE_COMMANDS.Count) - 1; index >= 0; index--)
        {
            if (JR.same(command, this.HIGH_SCORE_COMMANDS[index]))
            {
                return true;
            }
        }
        return false;
        }
    

        public virtual int32 getIndex(Command command)
        {
        for (int32 index = ((int32)this.HIGH_SCORE_COMMANDS.Count) - 1; index >= 0; index--)
        {
            if (JR.same(command, this.HIGH_SCORE_COMMANDS[index]))
            {
                return index;
            }
        }
        { JR.Throw(new JException("No Such Command")); return default; }
        }
    }
}

