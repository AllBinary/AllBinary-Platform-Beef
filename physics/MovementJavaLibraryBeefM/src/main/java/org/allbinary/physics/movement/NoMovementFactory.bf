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

    public class NoMovementFactory
    {
        public Movement movement;
        public static NoMovementFactory instance;

        static this()
        {
            NoMovementFactory.instance = new NoMovementFactory();
        }

        public this()
        {
            this.jfields_NoMovementFactory();
        }

        public void jfields_NoMovementFactory()
        {
            this.movement = new Movement();
        }
    

        public static NoMovementFactory getInstance()
        {
        return NoMovementFactory.instance;
        }
    

        public Movement getMovmentInstance()
        {
        return this.movement;
        }
    }
}

