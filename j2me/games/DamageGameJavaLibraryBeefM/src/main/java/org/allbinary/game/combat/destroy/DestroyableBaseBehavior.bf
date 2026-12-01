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

    public class DestroyableBaseBehavior : DestroyableInterface
    {
        public static DestroyableBaseBehavior instance;

        static this()
        {
            DestroyableBaseBehavior.instance = new DestroyableBaseBehavior();
        }

        public this()
        {
        }
    

        public static DestroyableBaseBehavior getInstance()
        {
        return DestroyableBaseBehavior.instance;
        }
    

        public virtual String getName()
        {
        return JR.getClass(this);
        }
    

        public virtual bool isDestroyed()
        {
        { JR.Throw(new JException(CommonStrings.getInstance().NOT_IMPLEMENTED)); return default; }
        }
    

        public virtual void setDestroyed(bool destroyed)
        {
        }
    }
}

