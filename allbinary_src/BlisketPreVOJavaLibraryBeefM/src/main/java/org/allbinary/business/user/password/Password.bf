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

    public class Password
    {
        public LogUtil logUtil;
        public String password;

        public void jfields_Password()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(String password)
        {
            this.jfields_Password();
        this.password = password;
        }
    

        public virtual void set(String value)
        {
        this.password = value;
        }
    

        public virtual String get()
        {
        return this.password;
        }
    

        public virtual Object isValid()
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        {
            Object valid = true;
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VALIDATION))
            {
                this.logUtil.putF(JR.cat("Password: ", JR.str(this.password)), this, commonStrings.IS_VALID);
            }
            if (!(StringValidationUtil.getInstance().isValidRequired(this.password, 6, UserData.MAXLEN)))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VALIDATION))
                {
                    this.logUtil.putF("Password is invalid", this, commonStrings.IS_VALID);
                }
                valid = false;
            }
            return valid;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VALIDATIONERROR))
            {
                this.logUtil.put("Failed to validate form", "Password", commonStrings.IS_VALID, e);
            }
            return false;
        }
        }
    

        public virtual String getValidationInfo()
        {
        if (!(StringValidationUtil.getInstance().isValidRequired(this.password, 6, UserData.MAXLEN)))
        {
            return "Please enter a Password with more than 6 characters.<br />";
        }
        StringUtil stringUtil = StringUtil.getInstance();
        return stringUtil.EMPTY_STRING;
        }
    

        public virtual BasicArrayList toVector(String secret)
        {
        this.password = StringUtil.getInstance().getNonNull(this.password);
        int32 random = new Random().nextInt(SuperCrypt.KEYMAX);
        BasicArrayList vector = new BasicArrayListD();
        vector.add(JR.toString(JR.boxInteger(random)));
        vector.add(secret);
        vector.add(new SuperCrypt(random).encrypt(this.password));
        return vector;
        }
    

        public virtual HashMap toHashMap(String secret)
        {
        this.password = StringUtil.getInstance().getNonNull(this.password);
        HashMap values = StdUtil.getInstance().createHashMap();
        int32 random = new Random().nextInt(SuperCrypt.KEYMAX);
        values.put(EntryData.getInstance().ENCRYPTION, JR.toString(JR.boxInteger(random)));
        values.put(UserData.SECRET, secret);
        values.put(UserData.PASSWORD, new SuperCrypt(random).encrypt(this.password));
        return values;
        }
    }
}

