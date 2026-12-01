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

    public class TableDataFactory
    {
        public String INTEGER_MAX_VALUE_STRING;
        public String ZERO_STRING;
        public static TableDataFactory instance;

        static this()
        {
            TableDataFactory.instance = new TableDataFactory();
        }

        public this()
        {
            this.jfields_TableDataFactory();
        }

        public void jfields_TableDataFactory()
        {
            this.INTEGER_MAX_VALUE_STRING = JInteger.toString(JInteger.MAX_VALUE);
            this.ZERO_STRING = CommonPhoneStrings.getInstance().ZERO;
        }
    

        public static TableDataFactory getInstance()
        {
        return TableDataFactory.instance;
        }
    }
}

