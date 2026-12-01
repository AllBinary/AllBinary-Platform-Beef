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

    public class GameOptionsFormFactory
    {
        public LogUtil logUtil;
        public static GameOptionsFormFactory instance;

        static this()
        {
            GameOptionsFormFactory.instance = new GameOptionsFormFactory();
        }

        public void jfields_GameOptionsFormFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_GameOptionsFormFactory();
        }
    

        public static GameOptionsFormFactory getInstance()
        {
        return GameOptionsFormFactory.instance;
        }
    

        public virtual CommandForm init(CommandListener commandListener, String title, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
        {
        {
            return new GameOptionsForm(commandListener, title, backgrounBasicColor, foregroundBasicColor);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.INIT, e);
            return CommandForm.getNullCommandForm();
        }
        }
    }
}

