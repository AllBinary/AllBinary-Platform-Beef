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

    public class PlatformKeyFactory
    {
        public static Object instance;

        static this()
        {
            PlatformKeyFactory.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public this()
        {
        }
    

        public static PlatformKeyFactory getInstance()
        {
        if (JR.same(PlatformKeyFactory.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            PlatformKeyFactory.instance = new PlatformKeyFactory();
        }
        return ((PlatformKeyFactory)(Object)(PlatformKeyFactory.instance));
        }
    

        public virtual String getString(int32 keyCode)
        {
        return J2MEGameKey.getString(keyCode);
        }
    

        public virtual bool isSubmission(Input input)
        {
        return J2MEKeyFactory.getInstance().isSubmission(input);
        }
    

        public virtual bool isDelete(Input input)
        {
        return J2MEKeyFactory.getInstance().isDelete(input);
        }
    

        public virtual bool isBackSpace(Input input)
        {
        return J2MEKeyFactory.getInstance().isBackSpace(input);
        }
    

        public virtual bool isLeft(Input input)
        {
        return J2MEKeyFactory.getInstance().isLeft(input);
        }
    

        public virtual bool isRight(Input input)
        {
        return J2MEKeyFactory.getInstance().isRight(input);
        }
    

        public virtual bool isUp(Input input)
        {
        return J2MEKeyFactory.getInstance().isUp(input);
        }
    

        public virtual bool isDown(Input input)
        {
        return J2MEKeyFactory.getInstance().isDown(input);
        }
    

        public virtual bool isEnter(Input input)
        {
        return J2MEKeyFactory.getInstance().isEnter(input);
        }
    }
}

