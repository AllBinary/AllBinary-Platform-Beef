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

    public class ScaleFactorFactory
    {
        public int32 DEFAULT_SCALE_FACTOR;
        public int32 DEFAULT_SCALE_VALUE;
        public static ScaleFactorFactory instance;

        static this()
        {
            ScaleFactorFactory.instance = new ScaleFactorFactory();
        }

        public this()
        {
            this.jfields_ScaleFactorFactory();
        }

        public void jfields_ScaleFactorFactory()
        {
            this.DEFAULT_SCALE_FACTOR = 10;
            this.DEFAULT_SCALE_VALUE = 1024;
        }
    

        public static ScaleFactorFactory getInstance()
        {
        return ScaleFactorFactory.instance;
        }
    }
}

