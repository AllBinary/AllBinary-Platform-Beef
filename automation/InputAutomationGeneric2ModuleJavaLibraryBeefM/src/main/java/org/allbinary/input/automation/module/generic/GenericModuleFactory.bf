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

    public class GenericModuleFactory : AbstractInputAutomationFactory
    {
        public static String NAME;

        static this()
        {
            GenericModuleFactory.NAME = JR.cat("Generic", JR.str(InputAutomationModuleData.MODULE_NAME_END));
        }
    

        public this() : base(GenericModuleFactory.NAME, new GenericModuleConfigurationJPanel())
        {
        
        }
    

        public override RunnableInterface getInstance()
        {
        GenericProfile genericProfile = (((GenericModuleConfigurationJPanel)(Object)(this.getConfigurationJPanel()))).getSelectedGenericProfile();
        InputAutomationActionInterface inputAutomationActionInterface = ((InputAutomationActionInterface)(Object)(new GenericInputAutomationAction()));
        return ((RunnableInterface)(Object)(new GenericInputAutomationWorker(inputAutomationActionInterface, genericProfile, new NoMotionRectangleConstraints(), new NoImageComparatorConstraints())));
        }
    }
}

