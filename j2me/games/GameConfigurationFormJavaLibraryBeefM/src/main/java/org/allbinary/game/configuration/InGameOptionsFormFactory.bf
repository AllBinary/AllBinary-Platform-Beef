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

    public class InGameOptionsFormFactory
    {
        public LogUtil logUtil;
        public CommandForm SINGLETON;
        public static Object instance;

        static this()
        {
            InGameOptionsFormFactory.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public this()
        {
            this.jfields_InGameOptionsFormFactory();
        }

        public void jfields_InGameOptionsFormFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.SINGLETON = CommandForm.getNullCommandForm();
        }
    

        public static InGameOptionsFormFactory getInstance()
        {
        if (JR.same(InGameOptionsFormFactory.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            InGameOptionsFormFactory.instance = new InGameOptionsFormFactory();
        }
        return ((InGameOptionsFormFactory)(Object)(InGameOptionsFormFactory.instance));
        }
    

        public virtual void init(CommandListener commandListener, Init initInterface, String title, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
        {
        {
            if (JR.same(this.SINGLETON, CommandForm.getNullCommandForm()))
            {
                initInterface.init();
                this.SINGLETON = new InGameOptionsForm(commandListener, title, backgrounBasicColor, foregroundBasicColor);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.INIT, e);
        }
        }
    

        public virtual CommandForm get()
        {
        return this.SINGLETON;
        }
    }
}

