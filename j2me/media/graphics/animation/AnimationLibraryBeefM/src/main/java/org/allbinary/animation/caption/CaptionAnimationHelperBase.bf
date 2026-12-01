// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class CaptionAnimationHelperBase : Animation
    {
        public static CaptionAnimationHelperBase INSTANCE;

        static this()
        {
            CaptionAnimationHelperBase.INSTANCE = new CaptionAnimationHelperBase();
        }

        public this()
        {
        }
    

        public virtual bool isShowing()
        {
        return false;
        }
    

        public virtual void tick()
        {
        }
    

        public virtual void update(String message, BasicColor basicColor)
        {
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        }
    }
}

