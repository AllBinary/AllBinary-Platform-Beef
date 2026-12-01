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

    public class NullLayer : Layer
    {
        public static NullLayer instance;

        static this()
        {
            NullLayer.instance = new NullLayer();
        }
    

        public static NullLayer getInstance()
        {
        return NullLayer.instance;
        }
    

        public this() : base(0, 0)
        {
        
        }
    

        public override void paint(Graphics graphics)
        {
        }
    }
}

