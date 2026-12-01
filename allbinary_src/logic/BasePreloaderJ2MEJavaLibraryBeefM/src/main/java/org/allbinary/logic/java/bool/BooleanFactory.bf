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

    public class BooleanFactory
    {
        public Object TRUE;
        public Object FALSE;
        public String TRUE_STRING;
        public String FALSE_STRING;
        public String YES;
        public String NO;
        public static BooleanFactory instance;

        static this()
        {
            BooleanFactory.instance = new BooleanFactory();
        }

        public this()
        {
            this.jfields_BooleanFactory();
        }

        public void jfields_BooleanFactory()
        {
            this.TRUE = JR.boxBoolean(true);
            this.FALSE = JR.boxBoolean(false);
            this.TRUE_STRING = JR.toString(this.TRUE);
            this.FALSE_STRING = JR.toString(this.FALSE);
            this.YES = "yes";
            this.NO = "no";
        }
    

        public static BooleanFactory getInstance()
        {
        return BooleanFactory.instance;
        }
    

        public virtual String toStringb(bool bool_)
        {
        if (bool_)
        {
            return this.TRUE_STRING;
        }
        else
        {
            return this.FALSE_STRING;
        }
        }
    }
}

