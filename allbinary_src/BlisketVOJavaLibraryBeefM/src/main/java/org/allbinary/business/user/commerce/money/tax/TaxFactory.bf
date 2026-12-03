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

    public class TaxFactory
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public String TAXATIONFILENAME;
        public static TaxFactory instance;

        static this()
        {
            TaxFactory.instance = new TaxFactory();
        }

        public void jfields_TaxFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.TAXATIONFILENAME = "taxationMethod.xml";
        }
    

        public static TaxFactory getInstance()
        {
        return TaxFactory.instance;
        }
    

        public this()
        {
            this.jfields_TaxFactory();
        }
    

        public virtual TaxModuleInterface getInstance(AbeClientInformationInterface abeClientInformation, StoreFrontInterface storeFrontInterface)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(URLGLOBALS.getMainPath());
        stringBuffer.append_(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH);
        stringBuffer.append_(storeFrontInterface.getName());
        stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
        stringBuffer.append_("generic");
        stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
        stringBuffer.append_("taxes");
        stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
        AbPath abPath = new AbPath(JR.toString(stringBuffer), this.TAXATIONFILENAME);
        TransformInfoObjectConfigData transformInfoObjectConfigData = TransformInfoObjectConfigData.getInstance();
        String data = new CryptFileReader(transformInfoObjectConfigData.UNCRYPTED_EXTENSION, transformInfoObjectConfigData.ENCRYPTED_EXTENSION).get(abPath);
        Document document = DomDocumentHelper.create(data);
        NodeList taxNameNodeList = document.getElementsByTagName(TaxData.NAME);
        for (int32 index = 0; index < taxNameNodeList.getLength(); index++)
        {
            Node node = taxNameNodeList.item(index);
            NodeList nodeList = node.getChildNodes();
            if (nodeList != null)
            {
                Node classNameNode = DomSearchHelper.getNode(DynamicObjectData.NAME, nodeList);
                if (classNameNode != null)
                {
                    String className = DomNodeHelper.getTextNodeValue(classNameNode);
                    return ((TaxModuleInterface)(Object)(AbeFactory.getInstance().getInstance(abeClientInformation, className)));
                }
                else
                {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAX))
                    {
                        this.logUtil.putF("Class Node Null", this, this.commonStrings.GET_INSTANCE);
                    }
                }
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAX))
                {
                    this.logUtil.putF("Tax Name Node Node Children", this, this.commonStrings.GET_INSTANCE);
                }
            }
        }
        return ((TaxModuleInterface)(Object)(new SimpleStateTaxModule()));
        }
    }
}

