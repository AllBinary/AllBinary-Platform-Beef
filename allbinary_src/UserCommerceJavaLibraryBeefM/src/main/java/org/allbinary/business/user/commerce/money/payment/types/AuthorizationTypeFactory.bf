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

    public class AuthorizationTypeFactory
    {
        public AuthorizationType NONE;
        public AuthorizationType VOICE;
        public AuthorizationType RETINAL;
        public AuthorizationType IMAGE;
        public AuthorizationType DNA;
        public AuthorizationType PRINT;
        public AuthorizationType CHIP;
        public static AuthorizationTypeFactory instance;

        static this()
        {
            AuthorizationTypeFactory.instance = new AuthorizationTypeFactory();
        }

        public this()
        {
            this.jfields_AuthorizationTypeFactory();
        }

        public void jfields_AuthorizationTypeFactory()
        {
            this.NONE = new AuthorizationType("None");
            this.VOICE = new AuthorizationType("Voice");
            this.RETINAL = new AuthorizationType("Retinal");
            this.IMAGE = new AuthorizationType("Image");
            this.DNA = new AuthorizationType("DNA");
            this.PRINT = new AuthorizationType("Print");
            this.CHIP = new AuthorizationType("Chip");
        }
    

        public static AuthorizationTypeFactory getInstance()
        {
        return AuthorizationTypeFactory.instance;
        }
    }
}

