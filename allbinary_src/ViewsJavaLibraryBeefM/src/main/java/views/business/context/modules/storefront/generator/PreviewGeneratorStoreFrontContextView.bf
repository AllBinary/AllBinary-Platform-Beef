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

    public class PreviewGeneratorStoreFrontContextView : GeneratorStoreFrontContextView
    {
        public LogUtil logUtil;

        public void jfields_PreviewGeneratorStoreFrontContextView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_PreviewGeneratorStoreFrontContextView();
        
        }
    

        public override String view()
        {
        {
            TransformInfoHttpInterface httpTransformInfoInterface = ((TransformInfoHttpInterface)(Object)(this.getTransformInfoInterface()));
            httpTransformInfoInterface.getPropertiesHashMap().put(TransformInfoData.getInstance().PARTIAL, JR.cat(JR.str(CommonSeps.getInstance().SPACE), JR.str(TransformInfosData.getInstance().PREVIEW)));
            return this.view(TransformInfosData.getInstance().PREVIEW);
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
    }
}

