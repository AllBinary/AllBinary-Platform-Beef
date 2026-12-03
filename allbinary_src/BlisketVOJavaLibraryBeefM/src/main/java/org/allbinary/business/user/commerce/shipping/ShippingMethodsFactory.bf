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

    public class ShippingMethodsFactory
    {
        public ShippingInterface defaultShippingMethodInterface;
        public Document document;
        public BasicArrayList shippingVector;
        public static String SHIPPINGMETHODSFILEPATHSTRING;
        public const String SHIPPINGMETHODSFILENAME = "shippingMethods.xml";

        static this()
        {
            {
        StringMaker stringBuffer = new StringMaker();
        String sep = AbPathData.getInstance().SEPARATOR;
        stringBuffer.append_(sep);
        stringBuffer.append_("generic");
        stringBuffer.append_(sep);
        stringBuffer.append_("shipping");
        stringBuffer.append_(sep);
        ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING = JR.toString(stringBuffer);
            }
        }
    
    

        public this(AbeClientInformationInterface abeClientInformation, StoreFrontInterface storeFrontInterface)
        {
        StringMaker stringBuffer = new StringMaker();
        String sep = AbPathData.getInstance().SEPARATOR;
        stringBuffer.append_(URLGLOBALS.getMainPath());
        stringBuffer.append_(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH);
        stringBuffer.append_(storeFrontInterface.getName());
        stringBuffer.append_(sep);
        stringBuffer.append_(ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING);
        AbPath abPath = ((AbPath)(Object)(new AbPath(JR.toString(stringBuffer), ShippingMethodsFactory.SHIPPINGMETHODSFILENAME)));
        String data = new CryptFileReader(TransformInfoObjectConfigData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION).get(abPath);
        this.document = DomDocumentHelper.create(data);
        this.shippingVector = new BasicArrayListD();
        NodeList nodeList = this.document.getElementsByTagName(ShippingMethodsData.NAME);
        for (int32 index = 0; index < nodeList.getLength(); index++)
        {
            Node node = nodeList.item(index);
            NodeList shippingMethodNodeChildren = node.getChildNodes();
            Node shippingMethodNameNode = DomSearchHelper.getNode(ShippingMethodData.NAME, shippingMethodNodeChildren);
            Node classNameNode = DomSearchHelper.getNode(DynamicObjectData.NAME, shippingMethodNameNode.getChildNodes());
            String shippingMethodClassName = DomNodeHelper.getTextNodeValue(classNameNode);
            ShippingInterface shippingMethodInterface = ((ShippingInterface)(Object)(AbeFactory.getInstance().getInstance(abeClientInformation, shippingMethodClassName)));
            this.shippingVector.add(shippingMethodInterface);
            Node defaultShippingMethodNameNode = DomSearchHelper.getNode(ShippingMethodData.DEFAULT, shippingMethodNameNode.getChildNodes());
            String defaultShippingMethodNameNodeValue = DomNodeHelper.getTextNodeValue(defaultShippingMethodNameNode);
            if ((defaultShippingMethodNameNodeValue != null) && (JString.compareTo(defaultShippingMethodNameNodeValue, ShippingMethodData.DEFAULT) == 0))
            {
                this.defaultShippingMethodInterface = shippingMethodInterface;
            }
        }
        if (this.shippingVector.size() < 1)
        {
            this.defaultShippingMethodInterface = new BasicWeightShippingModuleView();
            this.shippingVector.add(this.defaultShippingMethodInterface);
            this.shippingVector.add(new NoShippingModuleView());
        }
        }
    

        public virtual BasicArrayList getInstance()
        {
        return this.shippingVector;
        }
    

        public virtual ShippingInterface getDefaultInstance()
        {
        return this.defaultShippingMethodInterface;
        }
    }
}

