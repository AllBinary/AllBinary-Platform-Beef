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

    public class Visitor : VisitorInterface
    {
        public NullUtil nullUtil;
        public static Visitor instance;

        static this()
        {
            Visitor.instance = new Visitor();
        }

        public this()
        {
            this.jfields_Visitor();
        }

        public void jfields_Visitor()
        {
            this.nullUtil = NullUtil.getInstance();
        }
    

        public virtual Object visit(Object anyType)
        {
        return this.nullUtil.NULL_OBJECT;
        }
    

        public static Visitor getInstance()
        {
        return Visitor.instance;
        }
    }
}

