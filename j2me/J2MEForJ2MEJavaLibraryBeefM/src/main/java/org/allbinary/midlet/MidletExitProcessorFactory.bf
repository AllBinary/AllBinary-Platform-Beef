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

    public class MidletExitProcessorFactory
    {
        public static MidletExitProcessorFactory instance;

        static this()
        {
            MidletExitProcessorFactory.instance = new MidletExitProcessorFactory();
        }

        public this()
        {
        }
    

        public static MidletExitProcessorFactory getInstance()
        {
        return MidletExitProcessorFactory.instance;
        }
    

        public virtual Processor getExitInstance(MIDlet midlet)
        {
        if (AppletUtil.isAppletLoader(midlet) || J2MEUtil.isJ2ME())
        {
            return Processor.getInstance();
        }
        else
        {
            return new MidletExitProcessor(midlet);
        }
        }
    }
}

