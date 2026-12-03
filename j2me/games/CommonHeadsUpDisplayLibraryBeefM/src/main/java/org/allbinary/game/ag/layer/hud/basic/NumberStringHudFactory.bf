// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class NumberStringHudFactory
    {
        public NumberStringHud NULL_NUMBER_STRING_HUD;
        public static Object instance;

        static this()
        {
            NumberStringHudFactory.instance = NullUtil.getInstance();
        }

        public this()
        {
            this.jfields_NumberStringHudFactory();
        }

        public void jfields_NumberStringHudFactory()
        {
            this.NULL_NUMBER_STRING_HUD = this.createHud();
        }
    

        public static NumberStringHudFactory getInstance()
        {
        if (JR.same(NumberStringHudFactory.instance, NullUtil.getInstance()))
        {
            NumberStringHudFactory.instance = new NumberStringHudFactory();
        }
        return ((NumberStringHudFactory)(Object)(NumberStringHudFactory.instance));
        }
    

        public virtual NumberStringHud createHud()
        {
        {
            return new NumberStringHud(StringUtil.getInstance().EMPTY_STRING, 9, BasicHudFactory.getInstance().ABSOLUTE, 1, 0, BasicColorFactory.getInstance().NULL_COLOR);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            LogUtil logUtil = LogUtil.getInstance();
            CommonStrings commonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            { JR.Throw(new JRuntimeException()); return default; }
        }
        }
    }
}

