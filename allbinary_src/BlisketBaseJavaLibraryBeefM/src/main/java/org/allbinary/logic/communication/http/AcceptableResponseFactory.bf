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

    public class AcceptableResponseFactory
    {
        public AcceptableResponse HTML;
        public AcceptableResponse WML;
        public AcceptableResponse VXML;
        public static AcceptableResponseFactory instance;

        static this()
        {
            AcceptableResponseFactory.instance = new AcceptableResponseFactory();
        }

        public this()
        {
            this.jfields_AcceptableResponseFactory();
        }

        public void jfields_AcceptableResponseFactory()
        {
            this.HTML = new AcceptableResponse("text/html", "html", 0);
            this.WML = new AcceptableResponse("text/wml", "wml", 1);
            this.VXML = new AcceptableResponse("text/vxml", "vxml", 2);
        }
    

        public static AcceptableResponseFactory getInstance()
        {
        return AcceptableResponseFactory.instance;
        }
    }
}

