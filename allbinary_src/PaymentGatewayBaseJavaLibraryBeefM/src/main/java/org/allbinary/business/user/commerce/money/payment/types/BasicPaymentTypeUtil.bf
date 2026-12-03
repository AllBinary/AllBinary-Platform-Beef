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

    public class BasicPaymentTypeUtil
    {
        public BasicArrayList paymentTypeVector;
        public static BasicPaymentTypeUtil instance;

        static this()
        {
            BasicPaymentTypeUtil.instance = new BasicPaymentTypeUtil();
            {
            }
        }

        public void jfields_BasicPaymentTypeUtil()
        {
            this.paymentTypeVector = new BasicArrayListD();
        }
    
    

        public static BasicPaymentTypeUtil getInstance()
        {
        return BasicPaymentTypeUtil.instance;
        }
    

        public this()
        {
            this.jfields_BasicPaymentTypeUtil();
        }
    

        public virtual void add(BasicPaymentType paymentType)
        {
        this.paymentTypeVector.add(paymentType);
        }
    

        public virtual BasicPaymentType get(String paymentTypeString)
        {
        int32 size = this.paymentTypeVector.size();
        for (int32 i = 0; i < size; i++)
        {
            BasicPaymentType paymentType = ((BasicPaymentType)(Object)(this.paymentTypeVector.get(i)));
            if (JString.compareTo(paymentType.getName(), paymentTypeString) == 0)
            {
                return paymentType;
            }
        }
        { JR.Throw(new JException(JR.cat("Unknown PaymentType: ", JR.str(paymentTypeString)))); return default; }
        }
    

        public virtual bool isContain(BasicPaymentType paymentType)
        {
        return this.paymentTypeVector.contains(paymentType);
        }
    

        public virtual BasicArrayList difference(BasicArrayList a_PaymentTypeVector)
        {
        BasicArrayList diff = new BasicArrayListD();
        int32 size = this.paymentTypeVector.size();
        for (int32 i = 0; i < size; i++)
        {
            BasicPaymentType paymentType = ((BasicPaymentType)(Object)(this.paymentTypeVector.get(i)));
            if (!(a_PaymentTypeVector.contains(paymentType)))
            {
                diff.add(paymentType);
            }
        }
        return diff;
        }
    }
}

