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

    public class AndroidInfoFactory
    {
        public int32 version;
        public static AndroidInfoFactory instance;

        static this()
        {
            AndroidInfoFactory.instance = new AndroidInfoFactory();
        }

        public this()
        {
            this.jfields_AndroidInfoFactory();
        }

        public void jfields_AndroidInfoFactory()
        {
            this.version = JInteger.parseInt(Build.VERSION.SDK);
        }
    

        public static AndroidInfoFactory getInstance()
        {
        return AndroidInfoFactory.instance;
        }
    

        public virtual int32 getVersion()
        {
        return this.version;
        }
    }
}

