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

    public class TenderTypeFactory
    {
        public TenderType CREDITCARD;
        public TenderType CHECK;
        public TenderType ACH;
        public static TenderTypeFactory instance;

        static this()
        {
            TenderTypeFactory.instance = new TenderTypeFactory();
        }

        public this()
        {
            this.jfields_TenderTypeFactory();
        }

        public void jfields_TenderTypeFactory()
        {
            this.CREDITCARD = new TenderType("Credit Card");
            this.CHECK = new TenderType("Check");
            this.ACH = new TenderType("Ach");
        }
    

        public static TenderTypeFactory getInstance()
        {
        return TenderTypeFactory.instance;
        }
    }
}

