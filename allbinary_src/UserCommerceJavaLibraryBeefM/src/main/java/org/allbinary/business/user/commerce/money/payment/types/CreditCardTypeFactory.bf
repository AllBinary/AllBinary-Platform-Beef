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

    public class CreditCardTypeFactory
    {
        public CreditCardType VISA;
        public CreditCardType MASTERCARD;
        public CreditCardType DISCOVER;
        public CreditCardType AMERICANEXPRESS;
        public static CreditCardTypeFactory instance;

        static this()
        {
            CreditCardTypeFactory.instance = new CreditCardTypeFactory();
        }

        public this()
        {
            this.jfields_CreditCardTypeFactory();
        }

        public void jfields_CreditCardTypeFactory()
        {
            this.VISA = new CreditCardType("Visa");
            this.MASTERCARD = new CreditCardType("MasterCard");
            this.DISCOVER = new CreditCardType("Discover");
            this.AMERICANEXPRESS = new CreditCardType("AMX");
        }
    

        public static CreditCardTypeFactory getInstance()
        {
        return CreditCardTypeFactory.instance;
        }
    }
}

