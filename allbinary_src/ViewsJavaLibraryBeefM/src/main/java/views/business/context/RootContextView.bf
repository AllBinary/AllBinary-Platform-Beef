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

    public class RootContextView : HttpStoreComponentView, TransformTemplateInterface
    {
        public LogUtil logUtil;

        public void jfields_RootContextView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_RootContextView();
        
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("View Name: ", JR.str(transformInfoInterface.getName())), this, "RootContextView()");
        }
        }
    

        public override String view()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("View Name: ", JR.str(this.getTransformInfoInterface().getName())), this, "view()");
            }
            String viewName = this.getName();
            TransformInterface componentInterface = TransformFactory.getInstance().getInstance(this.abeClientInformation, viewName, this.getTransformInfoInterface());
            return componentInterface.view();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual String getName()
        {
        {
            NoTemplateTransformInfoObjectConfig objectConfig = new NoTemplateTransformInfoObjectConfig(this.getTransformInfoInterface(), this.getTransformInfoInterface().getObjectConfigInterface().toXmlDoc());
            BasicArrayList componentsVector = objectConfig.getTransforms();
            if (componentsVector.size() == 0)
            {
                { JR.Throw(new JException("Template View Not Set - No Components")); return default; }
            }
            if (componentsVector.size() > 1)
            {
                { JR.Throw(new JException(JR.cat("To Many Root Template Views: ", JR.str(componentsVector.size())))); return default; }
            }
            TransformInfo transformInfoInterface = ((TransformInfo)(Object)(componentsVector.get(0)));
            String viewName = transformInfoInterface.getName();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("Root Template With View Name: ", JR.str(viewName)), this, "getName()");
            }
            if (StringValidationUtil.getInstance().isEmpty(viewName))
            {
                { JR.Throw(new JException("Template View Not Set - No View Name")); return default; }
            }
            return viewName;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getName()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

