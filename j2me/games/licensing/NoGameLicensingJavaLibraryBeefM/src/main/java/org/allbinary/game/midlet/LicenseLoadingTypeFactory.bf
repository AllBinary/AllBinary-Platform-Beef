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

    public class LicenseLoadingTypeFactory
    {
        public LicenseLoadingType INITIAL_LOADING;
        public LicenseLoadingType GAME_START;
        public LicenseLoadingType LOGIN;
        public LicenseLoadingType OTHER;
        public static LicenseLoadingTypeFactory instance;

        static this()
        {
            LicenseLoadingTypeFactory.instance = new LicenseLoadingTypeFactory();
        }

        public this()
        {
            this.jfields_LicenseLoadingTypeFactory();
        }

        public void jfields_LicenseLoadingTypeFactory()
        {
            this.INITIAL_LOADING = new LicenseLoadingType("Initial Loading");
            this.GAME_START = new LicenseLoadingType("Game Start");
            this.LOGIN = new LicenseLoadingType("Login");
            this.OTHER = new LicenseLoadingType("Other/Usually The First Non Demo Level");
        }
    

        public static LicenseLoadingTypeFactory getIntance()
        {
        return LicenseLoadingTypeFactory.instance;
        }
    }
}

