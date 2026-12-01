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

    public class InputProcessorFactory
    {
        public InputProcessor inputProcessor;
        public static InputProcessorFactory instance;

        static this()
        {
            InputProcessorFactory.instance = new InputProcessorFactory();
        }

        public this()
        {
            this.jfields_InputProcessorFactory();
        }

        public void jfields_InputProcessorFactory()
        {
            this.inputProcessor = new InputProcessor();
        }
    

        public static InputProcessorFactory getInstance()
        {
        return InputProcessorFactory.instance;
        }
    

        public virtual InputProcessor getInputProcessor()
        {
        return this.inputProcessor;
        }
    }
}

