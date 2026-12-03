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

    public class CompoundTransform : AbTransformer
    {
        public LogUtil logUtil;
        public AbeClientInformationInterface abeClientInformation;

        public void jfields_CompoundTransform()
        {
            this.logUtil = LogUtil.getInstance();
            this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_CompoundTransform();
        
        this.setURIResolver(((URIResolver)(Object)(new StoreUriResolver(this.getTransformInfoInterface(), ((BasicUriResolver)(Object)(this.getURIResolver()))))));
        CompoundContextTransformInfoObjectConfig objectConfig = new CompoundContextTransformInfoObjectConfig(this.abeClientInformation, this.getTransformInfoInterface(), this.getTransformInfoInterface().getObjectConfigInterface().toXmlDoc());
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("\nObjectConfig: \n", JR.str(JR.toString(objectConfig))), this, this.commonStrings.CONSTRUCTOR);
        }
        InputStream templateInputStream = objectConfig.createInputStream();
        this.setInputStream(templateInputStream);
        }
    }
}

