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

    public class KeyFactoryInitializer : Init
    {
        public LogUtil logUtil;

        public this()
        {
            this.jfields_KeyFactoryInitializer();
        }

        public void jfields_KeyFactoryInitializer()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public override void init()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT);
        SmallIntegerSingletonFactory.getInstance().initWithRange(0x2D0, 6);
        }
    }
}

