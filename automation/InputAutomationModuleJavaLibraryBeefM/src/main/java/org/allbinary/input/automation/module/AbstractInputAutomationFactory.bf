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

    public class AbstractInputAutomationFactory : InputAutomationModuleFactoryInterface
    {
        public String name;
        public JPanel jPanel;
        public HelpSet helpSet;
    

        public this(String name, JPanel jPanel, HelpSet helpSet)
        {
        this.name = name;
        this.jPanel = jPanel;
        this.helpSet = helpSet;
        }
    

        public this(String name, JPanel jPanel)
        {
        this.name = name;
        this.jPanel = jPanel;
        URL url = JR.getClass(this).getResource("/help/Help.hs");
        this.helpSet = JavaHelpUtil.getInstance().getHelpSet(url);
        }
    

        public override String getName()
        {
        return this.name;
        }
    

        public override JPanel getConfigurationJPanel()
        {
        return this.jPanel;
        }
    

        public override HelpSet getHelpSet()
        {
        return this.helpSet;
        }
    }
}

