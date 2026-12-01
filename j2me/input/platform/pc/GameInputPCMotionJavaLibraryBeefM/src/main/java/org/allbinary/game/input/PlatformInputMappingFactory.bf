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

    public class PlatformInputMappingFactory
    {
        public LogUtil logUtil;
        public PersistentInputMapping inputToGameKeyMapping;
        public static PlatformInputMappingFactory instance;

        static this()
        {
            PlatformInputMappingFactory.instance = new PlatformInputMappingFactory();
        }

        public this()
        {
            this.jfields_PlatformInputMappingFactory();
        }

        public void jfields_PlatformInputMappingFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.inputToGameKeyMapping = PersistentInputMapping.getNullInstance();
        }
    

        public static PlatformInputMappingFactory getInstance()
        {
        return PlatformInputMappingFactory.instance;
        }
    

        public virtual PersistentInputMapping getPersistentInputMappingInstance()
        {
        {
            if (JR.same(this.inputToGameKeyMapping, PersistentInputMapping.getNullInstance()))
            {
                this.inputToGameKeyMapping = new MotionLaptopGameInputMapping();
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

