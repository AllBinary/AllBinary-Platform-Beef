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

    public class TestModuleFactory : AbstractInputAutomationFactory
    {
        public BlankModuleConfigurationJPanel blankModuleConfigurationJPanel;
        public static String NAME;

        static this()
        {
            TestModuleFactory.NAME = JR.cat("Test New Game", JR.str(InputAutomationModuleData.MODULE_NAME_END));
        }
    

        public this() : base(TestModuleFactory.NAME, new BlankModuleConfigurationJPanel())
        {
        
        }
    

        public override String getName()
        {
        return TestModuleFactory.NAME;
        }
    

        public override JPanel getConfigurationJPanel()
        {
        return this.blankModuleConfigurationJPanel;
        }
    

        public override RunnableInterface getInstance()
        {
        return null;
        }
    }
}

