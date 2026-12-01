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

    public class PaymentGatewayPrimaryKey : Serializable
    {
        public String storeName;
        public String name;
    

        public this(String storeName, String gatewayName)
        {
        this.setStoreName(storeName);
        this.setName(gatewayName);
        }
    

        public virtual String getStoreName()
        {
        return this.storeName;
        }
    

        public virtual void setStoreName(String storeName)
        {
        this.storeName = storeName;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual void setName(String name)
        {
        this.name = name;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("PaymentGatewayPrimaryKey");
        stringBuffer.append_("StoreFront");
        stringBuffer.append_(" =");
        stringBuffer.append_(this.getStoreName());
        stringBuffer.append_(CommonSeps.getInstance().SPACE);
        stringBuffer.append_("PaymentGateway");
        stringBuffer.append_("=");
        stringBuffer.append_(this.getName());
        return JR.toString(stringBuffer);
        }
    }
}

