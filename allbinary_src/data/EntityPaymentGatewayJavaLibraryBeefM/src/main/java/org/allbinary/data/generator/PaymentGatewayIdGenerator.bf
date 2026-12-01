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

    public class PaymentGatewayIdGenerator : UniqueIdGenerator
    {
        public String IDFILE;

        public void jfields_PaymentGatewayIdGenerator()
        {
            this.IDFILE = "paymentgatewayId";
        }
    

        public this()
        {
            this.jfields_PaymentGatewayIdGenerator();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(URLGLOBALS.getMainPath());
        stringBuffer.append_(PATH_GLOBALS.getInstance().INIT_PATH);
        stringBuffer.append_(this.IDFILE);
        stringBuffer.append_(UniqueIdGenerator.EXT);
        base.setFile(JR.toString(stringBuffer), this.IDFILE);
        }
    }
}

