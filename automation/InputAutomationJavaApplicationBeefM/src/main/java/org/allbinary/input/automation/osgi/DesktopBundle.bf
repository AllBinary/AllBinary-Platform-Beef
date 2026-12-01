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

    public class DesktopBundle
    {
        public Bundle bundle;
        public const String DESKTOP_SYMBOLIC_NAME = "org.knopflerfish.bundle.desktop";
    

        public this()
        {
        BundleContext bundleContext = InputAutomationBundleActivator.getBundleContext();
        if (bundleContext != null)
        {
            Bundle[] bundleArray = bundleContext.getBundles();
            for (int32 index = 0; index < ((int32)bundleArray.Count); index++)
            {
                Bundle bundle = bundleArray[index];
                String symbolicName = bundle.getSymbolicName();
                if (JString.compareTo(symbolicName, DesktopBundle.DESKTOP_SYMBOLIC_NAME) == 0)
                {
                    this.bundle = bundle;
                }
            }
        }
        else
        {
            JDialog textJDialog = new BasicTextJDialog("BundlContext is Null");
            textJDialog.setVisible(true);
        }
        }
    

        public virtual void start()
        {
        this.bundle.start();
        }
    }
}

