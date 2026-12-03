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

    public class PlatformFormInputMappingFactory
    {
        public LogUtil logUtil;
        public InputToGameKeyMapping inputToGameKeyMapping;
        public static Object instance;

        static this()
        {
            PlatformFormInputMappingFactory.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public this()
        {
            this.jfields_PlatformFormInputMappingFactory();
        }

        public void jfields_PlatformFormInputMappingFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.inputToGameKeyMapping = InputToGameKeyMapping.getNullInstance();
        }
    

        public static PlatformFormInputMappingFactory getInstance()
        {
        if (JR.same(PlatformFormInputMappingFactory.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            PlatformFormInputMappingFactory.instance = new PlatformFormInputMappingFactory();
        }
        return ((PlatformFormInputMappingFactory)(Object)(PlatformFormInputMappingFactory.instance));
        }
    

        public virtual InputToGameKeyMapping getOrCreate()
        {
        {
            if (JR.same(this.inputToGameKeyMapping, InputToGameKeyMapping.getNullInstance()))
            {
                PCKeyFactory pcKeyFactory = PCKeyFactory.getInstance();
                InputToGameKeyMapping inputToGameKeyMapping = new InputToGameKeyMapping();
                GameKeyFactory gameKeyFactory = GameKeyFactory.getInstance();
                BasicTouchInputFactory basicTouchInputFactory = BasicTouchInputFactory.getInstance();
                inputToGameKeyMapping.add(gameKeyFactory.UP, pcKeyFactory.DPAD_UP);
                inputToGameKeyMapping.add(gameKeyFactory.DOWN, pcKeyFactory.DPAD_DOWN);
                inputToGameKeyMapping.add(gameKeyFactory.LEFT, pcKeyFactory.DPAD_LEFT);
                inputToGameKeyMapping.add(gameKeyFactory.RIGHT, pcKeyFactory.DPAD_RIGHT);
                inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM1, pcKeyFactory.ENTER);
                inputToGameKeyMapping.add(gameKeyFactory.UP, basicTouchInputFactory.UP);
                inputToGameKeyMapping.add(gameKeyFactory.LEFT, basicTouchInputFactory.LEFT);
                inputToGameKeyMapping.add(gameKeyFactory.RIGHT, basicTouchInputFactory.RIGHT);
                inputToGameKeyMapping.add(gameKeyFactory.DOWN, basicTouchInputFactory.DOWN);
                this.inputToGameKeyMapping = inputToGameKeyMapping;
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
        }
        return this.inputToGameKeyMapping;
        }
    }
}

