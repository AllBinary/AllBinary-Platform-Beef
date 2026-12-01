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

    public class ThirdPartyMessageFactory
    {
        public String AUTHORIZED;
        public String NOT_AUTHORIZED;
        public String LINKAGE_ERROR;
        public static ThirdPartyMessageFactory instance;

        static this()
        {
            ThirdPartyMessageFactory.instance = new ThirdPartyMessageFactory();
        }

        public this()
        {
            this.jfields_ThirdPartyMessageFactory();
        }

        public void jfields_ThirdPartyMessageFactory()
        {
            this.AUTHORIZED = "Authorized";
            this.NOT_AUTHORIZED = "Not Authorized";
            this.LINKAGE_ERROR = "Linkage Error";
        }
    

        public static ThirdPartyMessageFactory getInstance()
        {
        return ThirdPartyMessageFactory.instance;
        }
    }
}

