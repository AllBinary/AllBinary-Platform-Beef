// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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

    public class AdvancedRTSLayerFormFactory : RTSLayerFormFactory
    {
        public LogUtil logUtil;
        public ScrollSelectionForm scrollSelectionForm;

        public void jfields_AdvancedRTSLayerFormFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(String label, ItemArraySingletonFactoryInterface itemArrayFactoryInterface)
        {
            this.jfields_AdvancedRTSLayerFormFactory();
        ScrollSelectionForm scrollSelectionForm = ScrollSelectionForm.getNullScrollSelectionForm();
        {
            ABCustomItem[] items = itemArrayFactoryInterface.getItems();
            scrollSelectionForm = RTSScrollSelectionFormFactory.getInstance(label, items);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
        this.scrollSelectionForm = scrollSelectionForm;
        }
    

        public override ScrollSelectionForm getInstance(RTSLayer rtsLayer)
        {
        return this.scrollSelectionForm;
        }
    }
}

