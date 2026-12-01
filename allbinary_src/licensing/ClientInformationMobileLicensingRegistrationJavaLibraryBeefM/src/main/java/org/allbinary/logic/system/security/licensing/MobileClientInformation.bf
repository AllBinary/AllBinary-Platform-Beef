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

    public class MobileClientInformation : AbeClientInformation
    {
        public const String DESC = "Mobile";
        public static String ANDROID_DESC;

        static this()
        {
            MobileClientInformation.ANDROID_DESC = JR.cat("Android", JR.str(MobileClientInformation.DESC));
        }
    

        public this(String name, String version, String specialName, String shortName) : base(name, version, JR.toString(new StringMaker().append_(specialName).append_(CommonSeps.getInstance().SPACE).append_(PartnerIdentifierFileUtil.getInstance().get())), shortName)
        {
        
        String string_ = this.getSpecialName();
        String number = JString.substring(string_, JString.length(string_) - 1);
        if (JInteger.getInteger(number) == null)
        {
            this.setHardSale(false);
        }
        CommonStrings commonStrings = CommonStrings.getInstance();
        if (this.isHardSale())
        {
            this.logUtil.putF("Use Hard Coded Selling", this, commonStrings.CONSTRUCTOR);
        }
        else
        {
            this.logUtil.putF("Don't Use Hard Coded Selling", this, commonStrings.CONSTRUCTOR);
        }
        }
    

        public override ABHashtable toHashtable()
        {
        ABHashtable hashtable = base.toHashtable();
        RegistrationConfiguration registrationConfiguration = RegistrationConfiguration.getInstance();
        hashtable.put(registrationConfiguration.NAME, registrationConfiguration.getRegistrationCode());
        return hashtable;
        }
    }
}

