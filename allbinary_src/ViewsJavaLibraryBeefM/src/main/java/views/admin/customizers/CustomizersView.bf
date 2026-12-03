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

    public class CustomizersView : HttpStoreComponentView, DomNodeInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public BasicArrayList customizersVector;

        public void jfields_CustomizersView()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_CustomizersView();
        
        this.customizersVector = TransformInfoEntityBuilder.getInstance().getNames(this.getWeblisketSession().getStoreName());
        }
    

        public virtual Node toXmlNode(Document document)
        {
        {
            Node node = document.createElement(TransformTemplateCustomizersData.NAME);
            BasicArrayList unsortedCustomizerViewVector = new BasicArrayListD();
            int32 size = this.customizersVector.size();
            for (int32 index = 0; index < size; index++)
            {
                String viewName = ((String)(Object)(this.customizersVector.get(index)));
                if ((((JString.indexOf(viewName, CustomizerTransformInfoData.NAME) > 0) && (JString.indexOf(viewName, GLOBALS2.EDIT) > 0)) && (JString.indexOf(viewName, BodyData.getInstance().VIEWNAMEKEY) > 0)) && (JString.indexOf(viewName, TitleData.getInstance().VIEWNAMEKEY) > 0))
                {
                    unsortedCustomizerViewVector.add(viewName);
                }
            }
            Object[] objectArray = ((Object[])(Object)(unsortedCustomizerViewVector.toArray()));
            Arrays.sort(objectArray, new StringComparator());
            for (int32 index = 0; index < ((int32)objectArray.Count); index++)
            {
                String viewName = ((String)(Object)(objectArray[index]));
                Node viewNameNode = ModDomHelper.createNameValueNodes(document, TransformTemplateCustomizerData.NAME, viewName, TransformTemplateCustomizerUtil.getInstance().getPageNameHack(viewName, this.getWeblisketSession().getStoreName()));
                node.appendChild(viewNameNode);
            }
            return node;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "toXmlNode", e);
            }
            return null;
        }
        }
    

        public virtual void addDomNodeInterfaces()
        {
        this.addDomNodeInterface(((DomNodeInterface)(Object)(this)));
        }
    

        public override String view()
        {
        {
            this.addDomNodeInterfaces();
            return base.view();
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

