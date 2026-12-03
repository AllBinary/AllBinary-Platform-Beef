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

    public class TransformInfoHttpComposite
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public TransformInfoHttpInterface transformInfoInterface;

        public void jfields_TransformInfoHttpComposite()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface)
        {
            this.jfields_TransformInfoHttpComposite();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("View Name: ", JR.str(transformInfoInterface.getName())), this, this.commonStrings.CONSTRUCTOR);
        }
        this.transformInfoInterface = ((TransformInfoHttpInterface)(Object)(transformInfoInterface));
        }
    

        public virtual TransformInfoInterface getTransformInfoInterface()
        {
        return this.transformInfoInterface;
        }
    

        public virtual WeblisketSession getWeblisketSession()
        {
        return new WeblisketSession(this.getPropertiesHashMap(), this.getPageContext());
        }
    

        public virtual PageContext getPageContext()
        {
        return this.transformInfoInterface.getPageContext();
        }
    

        public virtual HashMap getPropertiesHashMap()
        {
        return this.transformInfoInterface.getPropertiesHashMap();
        }
    }
}

