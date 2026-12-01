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

    public class TestInputExample : TestInputInterface
    {
        public int32 testValue;

        public this()
        {
        }
    

        public virtual void up()
        {
        }
    

        public virtual void down()
        {
        }
    

        public virtual void left()
        {
        this.testValue++;
        }
    

        public virtual void right()
        {
        this.testValue--;
        }
    

        public virtual void strafeLeft()
        {
        }
    

        public virtual void strafeRight()
        {
        }
    

        public virtual void paint(Graphics graphics)
        {
        }
    

        public virtual void paintThreed(Graphics graphics)
        {
        }
    }
}

