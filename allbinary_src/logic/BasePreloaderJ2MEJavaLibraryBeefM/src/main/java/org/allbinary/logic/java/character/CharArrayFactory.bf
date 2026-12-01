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

    public class CharArrayFactory
    {
        public char16[] zeroCharArray;
        public static CharArrayFactory instance;

        static this()
        {
            CharArrayFactory.instance = new CharArrayFactory();
        }

        public this()
        {
            this.jfields_CharArrayFactory();
        }

        public void jfields_CharArrayFactory()
        {
            this.zeroCharArray = new char16[0];
        }
    

        public static CharArrayFactory getInstance()
        {
        return CharArrayFactory.instance;
        }
    

        public virtual char16[] getZeroCharArray()
        {
        return this.zeroCharArray;
        }
    }
}

