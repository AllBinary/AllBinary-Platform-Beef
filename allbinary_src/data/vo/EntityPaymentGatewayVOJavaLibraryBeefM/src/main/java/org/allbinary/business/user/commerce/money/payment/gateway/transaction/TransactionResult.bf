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

    public class TransactionResult : TransactionResultInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public HashMap keyValuePairs;
        public String result;

        public void jfields_TransactionResult()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(String result)
        {
            this.jfields_TransactionResult();
        {
            this.result = result;
            Tokenizer tokenizer = new Tokenizer(CommonSeps.getInstance().AMPERSAND);
            BasicArrayList tokens = tokenizer.getTokensFromString(result, new BasicArrayListD());
            Tokenizer tokenizer2 = new Tokenizer(CommonSeps.getInstance().EQUALS);
            ABHashtable hashtable = tokenizer2.getTokens(tokens);
            this.keyValuePairs.putAll(hashtable);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String exceptionMessage = "TransactionResult Constructor Failed";
            this.logUtil.putF(exceptionMessage, this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public this(HashMap keyValuePairs)
        {
            this.jfields_TransactionResult();
            var keyValuePairs = keyValuePairs;
        keyValuePairs = keyValuePairs;
        this.result = "Needs to have the hashmap converted to string for other constructor";
        }
    

        public override String toString()
        {
        return this.result;
        }
    

        public virtual HashMap toHashMap()
        {
        return this.keyValuePairs;
        }
    

        public BasicArrayList getAllPossibleKeys()
        {
        PaymentTransactionKeysFactory paymentTransactionKeysFactory = PaymentTransactionKeysFactory.getInstance();
        BasicArrayList verisignResponseKeys = new BasicArrayListD();
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.RESULT));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.PNREF));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.RESPMSG));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.AUTHCODE));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.AVSADDR));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.AVSZIP));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.ORIGRESULT));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.STATUS));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.FRAUDCODE));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.FRAUDMSG));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.ERRCODE));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.SCORE));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.REASON1));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.REASON2));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.REASON3));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.EXCEPTION1));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.EXCEPTION2));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.EXCEPTION3));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.EXCEPTION4));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.EXCEPTION5));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.EXCEPTION6));
        verisignResponseKeys.add(JR.toString(paymentTransactionKeysFactory.EXCEPTION7));
        return verisignResponseKeys;
        }
    

        public virtual BasicArrayList getValues()
        {
        BasicArrayList keyVector = this.getAllPossibleKeys();
        BasicArrayList valueVector = new BasicArrayListD();
        int32 size = keyVector.size();
        for (int32 i = 0; i < size; i++)
        {
            String key = ((String)(Object)(keyVector.get(i)));
            if (this.keyValuePairs.containsKey(key))
            {
                valueVector.add(this.keyValuePairs.get(key));
            }
            else
            {
                StringUtil stringUtil = StringUtil.getInstance();
                valueVector.add(stringUtil.EMPTY_STRING);
            }
        }
        return valueVector;
        }
    

        public virtual String getPnRef()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().PNREF))));
        }
    

        public virtual String getRespMsg()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().RESPMSG))));
        }
    

        public virtual String getResult()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().RESULT))));
        }
    

        public virtual String getScore()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().SCORE))));
        }
    

        public virtual String getStatus()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().STATUS))));
        }
    

        public virtual String getFraudCode()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().FRAUDCODE))));
        }
    

        public virtual String getFraudMsg()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().FRAUDMSG))));
        }
    

        public virtual String getOrigResult()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().ORIGRESULT))));
        }
    

        public virtual String getAvsAddr()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().AVSADDR))));
        }
    

        public virtual String getAvsZip()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().AVSZIP))));
        }
    

        public virtual String getErrCode()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().ERRCODE))));
        }
    

        public virtual String getException1()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().EXCEPTION1))));
        }
    

        public virtual String getException2()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().EXCEPTION2))));
        }
    

        public virtual String getException3()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().EXCEPTION3))));
        }
    

        public virtual String getException4()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().EXCEPTION4))));
        }
    

        public virtual String getException5()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().EXCEPTION5))));
        }
    

        public virtual String getException6()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().EXCEPTION6))));
        }
    

        public virtual String getException7()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().EXCEPTION7))));
        }
    

        public virtual String getReason1()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().REASON1))));
        }
    

        public virtual String getReason2()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().REASON2))));
        }
    

        public virtual String getReason3()
        {
        return ((String)(Object)(this.keyValuePairs.get(JR.toString(PaymentTransactionKeysFactory.getInstance().REASON3))));
        }
    }
}

