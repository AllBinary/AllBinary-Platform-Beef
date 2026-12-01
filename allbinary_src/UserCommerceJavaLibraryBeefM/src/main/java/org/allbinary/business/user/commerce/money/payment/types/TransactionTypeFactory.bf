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

    public class TransactionTypeFactory
    {
        public TransactionType SALE;
        public TransactionType CREDIT;
        public TransactionType AUTHORIZATION;
        public TransactionType DELAYEDCAPTURE;
        public TransactionType VOID;
        public TransactionType INQUIRY;
        public static TransactionTypeFactory instance;

        static this()
        {
            TransactionTypeFactory.instance = new TransactionTypeFactory();
        }

        public this()
        {
            this.jfields_TransactionTypeFactory();
        }

        public void jfields_TransactionTypeFactory()
        {
            this.SALE = new TransactionType("Sale");
            this.CREDIT = new TransactionType("Credit");
            this.AUTHORIZATION = new TransactionType("Authorization");
            this.DELAYEDCAPTURE = new TransactionType("Delayed Capture");
            this.VOID = new TransactionType("Void");
            this.INQUIRY = new TransactionType("Inquiry");
        }
    

        public static TransactionTypeFactory getInstance()
        {
        return TransactionTypeFactory.instance;
        }
    }
}

