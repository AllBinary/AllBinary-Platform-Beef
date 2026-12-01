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

    public class SimpleStateTaxModule : TaxModuleInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public StreetAddress streetAddress;
        public StoreFrontInterface storeFrontInterface;
        public String ALL;
        public String STATETAXPATH;
        public String STATETAXFILE;
        public Document document;

        public void jfields_SimpleStateTaxModule()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.ALL = CommonPhoneStrings.getInstance().STAR;
            this.STATETAXPATH = "/generic/taxes/";
            this.STATETAXFILE = "stateTaxation.xml";
        }
    

        public this()
        {
            this.jfields_SimpleStateTaxModule();
        }
    

        public virtual Object getTaxRate(StreetAddress streetAddress, StoreFrontInterface storeFrontInterface)
        {
        this.streetAddress = streetAddress;
        this.storeFrontInterface = storeFrontInterface;
        AbPath fileAbPath = new AbPath(JR.cat(JR.cat(JR.cat(JR.str(URLGLOBALS.getMainPath()), JR.str(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)), JR.str(this.storeFrontInterface.getName())), JR.str(this.STATETAXPATH)), this.STATETAXFILE);
        String data = new CryptFileReader(TransformInfoObjectConfigData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION).get(fileAbPath);
        this.document = DomDocumentHelper.create(data);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAX))
        {
            this.logUtil.putF(JR.cat("Tax Doc: ", JR.str(XmlDocumentHelper.toString(this.document))), this, "getTaxRate");
        }
        String state = this.streetAddress.getState();
        String country = this.streetAddress.getCountry();
        state = JString.toUpperCase(state);
        NodeList nodeList = this.document.getElementsByTagName(TaxData.NAME);
        for (int32 index = 0; index < nodeList.getLength(); index++)
        {
            Node node = nodeList.item(index);
            NodeList taxNodeChildren = node.getChildNodes();
            Node streetAddressNode = DomSearchHelper.getNode(StreetAddressData.NAME, taxNodeChildren);
            StreetAddress taxableStreetAddress = new StreetAddress(streetAddressNode);
            StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
            if (((!(stringValidationUtil.isEmpty(country))) && (!(stringValidationUtil.isEmpty(taxableStreetAddress.getCountry())))) && (JString.compareTo(country, taxableStreetAddress.getCountry()) == 0))
            {
                if (((state != null) && (taxableStreetAddress.getState() != null)) && (JString.compareTo(state, taxableStreetAddress.getState()) == 0))
                {
                    Node rateNode = DomSearchHelper.getNode(TaxData.RATE, taxNodeChildren);
                    String taxRate = DomNodeHelper.getTextNodeValue(rateNode);
                    Object taxRateFloat = JR.boxFloat(JR.floatValue(JR.boxFloat(taxRate)) * 0.01);
                    return taxRateFloat;
                }
            }
        }
        return JR.boxFloat(0);
        }
    

        public virtual Object isValid(StreetAddress streetAddress, StoreFrontInterface storeFrontInterface)
        {
        {
            this.streetAddress = streetAddress;
            this.storeFrontInterface = storeFrontInterface;
            AbPath fileAbPath = new AbPath(JR.cat(JR.cat(JR.cat(JR.str(URLGLOBALS.getMainPath()), JR.str(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)), JR.str(this.storeFrontInterface.getName())), JR.str(this.STATETAXPATH)), this.STATETAXFILE);
            String data = new CryptFileReader(TransformInfoObjectConfigData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION).get(fileAbPath);
            this.document = DomDocumentHelper.create(data);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAX))
            {
                this.logUtil.putF(JR.cat("Tax Doc: ", JR.str(XmlDocumentHelper.toString(this.document))), this, this.commonStrings.IS_VALID);
            }
            String country = this.streetAddress.getCountry();
            Node rootNode = this.document.getElementsByTagName(TransformInfoObjectConfigData.getInstance().NAME).item(0);
            NodeList nodeList = this.document.getElementsByTagName(TaxData.NAME);
            for (int32 index = 0; index < nodeList.getLength(); index++)
            {
                Node node = nodeList.item(index);
                NodeList taxNodeChildren = node.getChildNodes();
                Node streetAddressNode = DomSearchHelper.getNode(StreetAddressData.NAME, taxNodeChildren);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAX))
                {
                    StringMaker stringBuffer = new StringMaker();
                    stringBuffer.append_("StreetAddress Node: ");
                    stringBuffer.append_(streetAddressNode.getNodeName());
                    stringBuffer.append_(" Value: ");
                    stringBuffer.append_(streetAddressNode.getNodeValue());
                    stringBuffer.append_(" Number Of Children: ");
                    stringBuffer.appendint(((int32)(streetAddressNode.getChildNodes().getLength())));
                    this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.IS_VALID);
                }
                StreetAddress taxableStreetAddress = new StreetAddress(streetAddressNode);
                StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
                if (((!(stringValidationUtil.isEmpty(country))) && (!(stringValidationUtil.isEmpty(taxableStreetAddress.getCountry())))) && (JString.compareTo(taxableStreetAddress.getCountry(), this.ALL) == 0))
                {
                    return true;
                }
                if (((!(stringValidationUtil.isEmpty(country))) && (!(stringValidationUtil.isEmpty(taxableStreetAddress.getCountry())))) && (JString.compareTo(country, taxableStreetAddress.getCountry()) == 0))
                {
                    String state = this.streetAddress.getState();
                    if (state != null)
                    {
                        return true;
                    }
                }
            }
            return false;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Failed to validate", this, this.commonStrings.IS_VALID, e);
            }
            return false;
        }
        }
    }
}

