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

    public class TitleView : DomNodeInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public String title;
        public const String NAME = "None";

        public void jfields_TitleView()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_TitleView();
        this.title = TitleView.NAME;
        }
    

        public this(Node node)
        {
            this.jfields_TitleView();
        Node titleTextNode = DomSearchHelper.getNode(TitleData.getInstance().TEXT, node.getChildNodes());
        Node valueNode = DomSearchHelper.getNode(DomData.VALUE, titleTextNode.getChildNodes());
        this.title = DomNodeHelper.getTextNodeValue(valueNode);
        if (StringValidationUtil.getInstance().isEmpty(this.title))
        {
            this.title = TitleView.NAME;
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Title: ", JR.str(this.getTitle())), this, "Consructor()");
        }
        }
    

        public this(HashMap hashMap)
        {
            this.jfields_TitleView();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("HashMap: ", JR.str(JR.toString(hashMap))), this, this.commonStrings.CONSTRUCTOR);
        }
        this.getFormData(hashMap);
        }
    

        public virtual String getTitle()
        {
        return this.title;
        }
    

        public virtual void getFormData(HashMap hashMap)
        {
        this.title = ((String)(Object)(hashMap.get(TitleData.getInstance().TEXT)));
        if (StringValidationUtil.getInstance().isEmpty(this.title))
        {
            this.title = TitleView.NAME;
        }
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(TitleData.getInstance().TEXT, this.getTitle());
        return hashMap;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        HashMap hashMap = this.toHashMap();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("TitleView HashMap: ", JR.str(JR.toString(hashMap))), this, "toXmlNode()");
        }
        return ModDomHelper.createNameValueNodes(document, TitleData.getInstance().NAME, hashMap);
        }
    }
}

