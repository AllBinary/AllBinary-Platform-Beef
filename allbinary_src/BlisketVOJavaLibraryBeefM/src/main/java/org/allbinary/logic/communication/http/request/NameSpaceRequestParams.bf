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

    public class NameSpaceRequestParams : RequestParams
    {
        public LogUtil logUtil;

        public void jfields_NameSpaceRequestParams()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this() : base()
        {
            this.jfields_NameSpaceRequestParams();
        
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
        {
            this.logUtil.putF("Constructing empty", this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public this(HttpServletRequest httpServletRequest) : base(httpServletRequest)
        {
            this.jfields_NameSpaceRequestParams();
        
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
        {
            this.logUtil.putF("Constructing from HttpServletRequest", this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public this(PageContext pageContext) : base(pageContext)
        {
            this.jfields_NameSpaceRequestParams();
        
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
        {
            this.logUtil.putF("Constructing from PageContext", this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public Node createPackageNode(Document document, String packageName, HashMap packagePropertiesHashMap)
        {
        Node node = document.createElement(packageName);
        Set propertyKeySet = packagePropertiesHashMap.keySet();
        Object[] propertyKeySetArray = propertyKeySet.toArray();
        int32 size = ((int32)propertyKeySetArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            String propertyName = ((String)(Object)(propertyKeySetArray[index]));
            String propertyValue = ((String)(Object)(packagePropertiesHashMap.get(propertyName)));
            Node propertyNode = ModDomHelper.createTextNode(document, propertyName, propertyValue);
            node.appendChild(propertyNode);
        }
        return node;
        }
    

        public Node createPackageMultiNode(Document document, NameSpaceRequestParam nameSpaceRequestParam, String packageName, HashMap packagePropertiesHashMap)
        {
        int32 beginIndex = JString.indexOf(packageName, ((char16)'['));
        String indexValue = JString.substring(packageName, beginIndex + 1, JString.length(packageName) - 1);
        String multiElementPackage = JString.substring(packageName, 0, beginIndex);
        String selectedValue = nameSpaceRequestParam.getValue();
        String propertyValue = ((String)(Object)(packagePropertiesHashMap.get(DomData.VALUE)));
        if (JString.compareTo(propertyValue, NameSpaceRequestParamData.VALUE) != 0)
        {
            selectedValue = propertyValue;
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
        {
            this.logUtil.putF(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat("\nAppending Multinode Element: ", JR.str(multiElementPackage)), "["), JR.str(indexValue)), "] "), JR.str(selectedValue)), this, "createPackageMultiNode");
        }
        Node nextNode = ModDomHelper.createNameValueNodes(document, multiElementPackage, selectedValue);
        Node indexNode = ModDomHelper.createTextNode(document, DomData.INDEX, indexValue);
        nextNode.appendChild(indexNode);
        return nextNode;
        }
    

        public Node getRootNode(String rootElementPackage, HashMap packagePropertiesHashMap, Document document)
        {
        Node rootNode = DomSearchHelper.getNodeNoThrow(rootElementPackage, document.getChildNodes());
        if (rootNode == null)
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
            {
                this.logUtil.putF(JR.cat(JR.cat(JR.cat(JR.cat("\nAppending Document Root: ", "\nElementName: "), JR.str(rootElementPackage)), "\nProperties: "), JR.str(JR.toString(packagePropertiesHashMap))), this, "getRootNode");
            }
            Node node = this.createPackageNode(document, rootElementPackage, packagePropertiesHashMap);
            document.appendChild(node);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
            {
                this.logUtil.putF(JR.cat("\nAppended Document Created: ", JR.str(XmlDocumentHelper.toString(document))), this, "getRootNode");
            }
            return node;
        }
        else
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
            {
                this.logUtil.putF("\nUsing Existing Root Node", this, "getRootNode");
            }
            return rootNode;
        }
        }
    

        public Node addNewProperties(Document document, Node node, HashMap nextPackagePropertiesHashMap)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
        {
            this.logUtil.putF(JR.toString(new StringMaker().append_("\nAdding Any New Properties: ").append_(JR.toString(nextPackagePropertiesHashMap)).append_("\nto node: ").append_(node.getNodeName())), this, "addNewProperties");
        }
        Set propertyNameSet = nextPackagePropertiesHashMap.keySet();
        Object[] propertyNameSetArray = propertyNameSet.toArray();
        int32 size = ((int32)propertyNameSetArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            String nextPropertyName = ((String)(Object)(propertyNameSetArray[index]));
            String propertyValue = StringUtil.getInstance().getNonNull(((String)(Object)(nextPackagePropertiesHashMap.get(nextPropertyName))));
            Node valueNode = DomSearchHelper.getNodeNoThrow(nextPropertyName, node.getChildNodes());
            if (valueNode != null)
            {
                String existingElementNodeTextNodeValue = DomNodeHelper.getTextNodeValue(valueNode);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
                {
                    this.logUtil.putF(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat("\nIf property: \"", JR.str(nextPropertyName)), " is the same as:\n"), "Node: "), JR.str(node.getNodeName())), " then: "), JR.str(propertyValue)), "=="), JR.str(existingElementNodeTextNodeValue)), this, "addNewProperties");
                }
                if (JString.compareTo(propertyValue, existingElementNodeTextNodeValue) != 0)
                {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
                    {
                        this.logUtil.putF("At least one Property from NameSpaceRequest Package was different from Node", this, "addNewProperties");
                    }
                    { JR.Throw(new JException("Property Modifications Should Not Occur")); return default; }
                }
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
                {
                    this.logUtil.putF(JR.cat(JR.cat(JR.cat("Adding a new Property: ", JR.str(nextPropertyName)), "="), JR.str(propertyValue)), this, "addNewProperties");
                }
                Node newPropertyNode = ModDomHelper.createTextNode(document, nextPropertyName, propertyValue);
                node.appendChild(newPropertyNode);
            }
        }
        return node;
        }
    

        public bool isElementValueTextNodeEqual(HashMap nextPackagePropertiesHashMap, Node node)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
        {
            this.logUtil.putF(JR.cat(JR.cat(JR.cat("\nComparing the value property in: ", JR.str(JR.toString(nextPackagePropertiesHashMap))), "\nto node child leaves of node: "), JR.str(node.getNodeName())), this, "isElementValueTextNodeEqual");
        }
        String propertyValue = ((String)(Object)(nextPackagePropertiesHashMap.get(DomData.VALUE)));
        Node valueNode = DomSearchHelper.getNodeNoThrow(DomData.VALUE, node.getChildNodes());
        if (valueNode != null)
        {
            String existingElementNodeTextNodeValue = DomNodeHelper.getTextNodeValue(valueNode);
            if (JString.compareTo(propertyValue, existingElementNodeTextNodeValue) == 0)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
                {
                    this.logUtil.putF("Value Node is the same", this, "isElementValueTextNodeEqual");
                }
                return true;
            }
        }
        else
        {
            return true;
        }
        return false;
        }
    

        public int32 isElementValueTextNodeUnique(HashMap nextPackagePropertiesHashMap, BasicArrayList elementNodeVector)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
        {
            this.logUtil.putF(JR.cat(JR.cat("\nComparing Properties of: ", JR.str(elementNodeVector.size())), " Nodes"), this, "isElementValueTextNodeUnique");
        }
        int32 size = elementNodeVector.size();
        for (int32 index = 0; index < size; index++)
        {
            Node existingElementNode = ((Node)(Object)(elementNodeVector.get(index)));
            if (this.isElementValueTextNodeEqual(nextPackagePropertiesHashMap, existingElementNode))
            {
                return index;
            }
        }
        return -1;
        }
    

        public Document addChildren(Document document, Node rootNode, NameSpaceRequestParam nameSpaceRequestParam)
        {
        Node node = rootNode;
        BasicArrayList packageVector = nameSpaceRequestParam.getPackages();
        int32 size = packageVector.size();
        for (int32 index = 1; index < size; index++)
        {
            String nextPackageName = ((String)(Object)(packageVector.get(index)));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
            {
                this.logUtil.putF(JR.toString(new StringMaker().append_("\nTrying to Add Child to Node: ").append_(node.getNodeName()).append_("\nwith new PackageName: ").append_(nextPackageName)), this, "addChildren");
            }
            HashMap nextPackagePropertiesHashMap = nameSpaceRequestParam.getPackageProperties(index);
            BasicArrayList elementNodeVector = DomSearchHelper.getAllNodesNoThrow(nextPackageName, node.getChildNodes());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
            {
                this.logUtil.putF(JR.cat(JR.cat("\nDocument Contains ", JR.str(elementNodeVector.size())), " Node(s) With Same Name"), this, "addChildren");
            }
            int32 isElementValueTextNodeUniqueIndex = this.isElementValueTextNodeUnique(nextPackagePropertiesHashMap, elementNodeVector);
            if (((elementNodeVector.size() == 0) || (isElementValueTextNodeUniqueIndex == (-1))) && (!(JString.endsWith(nextPackageName, CommonSeps.getInstance().BRACKET_CLOSE))))
            {
                Node nextNode = this.createPackageNode(document, nextPackageName, nextPackagePropertiesHashMap);
                node.appendChild(nextNode);
                node = nextNode;
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
                {
                    this.logUtil.putF(JR.cat("\nAppended Package: ", JR.str(node.getNodeName())), this, "addChildren");
                    this.logUtil.putF(JR.cat("\nAppended Document Created: ", JR.str(XmlDocumentHelper.toString(document))), this, "addChildren");
                }
            }
            else if (JString.endsWith(nextPackageName, CommonSeps.getInstance().BRACKET_CLOSE))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
                {
                    this.logUtil.putF("Package is MultiNode: just append", this, "addChildren");
                }
                Node nextNode = this.createPackageMultiNode(document, nameSpaceRequestParam, nextPackageName, nextPackagePropertiesHashMap);
                node.appendChild(nextNode);
                node = nextNode;
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
                {
                    this.logUtil.putF(JR.cat("\nAppended Multinode Element: ", JR.str(XmlDocumentHelper.toString(document))), this, "addChildren");
                }
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
                {
                    this.logUtil.putF("Value Node already exists: Now compare (properties to leaf nodes)", this, "addChildren");
                }
                Node nodeNameDuplicateNode = ((Node)(Object)(elementNodeVector.get(isElementValueTextNodeUniqueIndex)));
                node = this.addNewProperties(document, nodeNameDuplicateNode, nextPackagePropertiesHashMap);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
                {
                    this.logUtil.putF("\nDuplicate Node Found: Moving to next child ^", this, "addChildre");
                }
            }
        }
        return document;
        }
    

        public Document addNameSpace(String key, String value, Document document)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
        {
            this.logUtil.putF(JR.toString(new StringMaker().append_("NameSpace key: ").append_(key).append_(" Value: ").append_(value)), this, "addNameSpace");
        }
        NameSpaceRequestParam nameSpaceRequestParam = new NameSpaceRequestParam(key, value);
        BasicArrayList packageVector = nameSpaceRequestParam.getPackages();
        int32 size = packageVector.size();
        for (int32 index = 0; index < size; index++)
        {
            String packageName = ((String)(Object)(packageVector.get(index)));
            HashMap packagePropertiesHashMap = nameSpaceRequestParam.getPackageProperties(packageVector.indexOf(packageName));
            Node rootNode = this.getRootNode(packageName, packagePropertiesHashMap, document);
            if (index < (size - 1))
            {
                return this.addChildren(document, ((Node)(Object)(rootNode)), nameSpaceRequestParam);
            }
        }
        return document;
        }
    

        public override HashMap toHashMap()
        {
        Document document = DomDocumentHelper.create();
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        Set keys = this.getMap().keySet();
        Object[] keyArray = keys.toArray();
        int32 keySize = ((int32)keyArray.Count);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
        {
            this.logUtil.putF(JR.cat("NameSpace Request Size: ", JR.str(keys.size())), this, "toHashMap");
        }
        for (int32 i = 0; i < keySize; i++)
        {
            String key = ((String)(Object)(keyArray[i]));
            Object anyType = this.getMap().get(key);
            String className = ((String)(Object)(JR.getClass(anyType)));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
            {
                this.logUtil.putF(JR.cat("Request Param Class: ", JR.str(className)), this, "toHashMap");
            }
            if ((this.getMap().get(key) is String))
            {
                String value = ((String)(Object)(this.getMap().get(key)));
                if (JString.indexOf(key, NameSpaceRequestParamData.NAME) < 0)
                {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
                    {
                        this.logUtil.putF(JR.cat(JR.cat(JR.cat("Not NameSpace key: ", JR.str(key)), " Value: "), JR.str(value)), this, "toHashMap()");
                    }
                    hashMap.put(JString.newString(key), JString.newString(value));
                }
                else
                {
                    document = this.addNameSpace(JString.newString(key), JString.newString(value), document);
                }
            }
            else if ((this.getMap().get(key) is String[]))
            {
                String[] values = ((String[])(Object)(this.getMap().get(key)));
                if (JString.indexOf(key, NameSpaceRequestParamData.NAME) < 0)
                {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
                    {
                        this.logUtil.putF(JR.cat(JR.cat(JR.cat("Not NameSpace key: ", JR.str(key)), " Value: "), JR.str(values[0])), this, "toHashMap()");
                    }
                    hashMap.put(JString.newString(key), JString.newString(values[0]));
                }
                else
                {
                    document = this.addNameSpace(JString.newString(key), JString.newString(values[0]), document);
                }
            }
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
        {
            this.logUtil.putF(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat("NameSpaceRequestParams: ", JR.str(JR.toString(this.getMap()))), "\ntoHashMap(): "), JR.str(JR.toString(hashMap))), "\nDocument Created: "), JR.str(XmlDocumentHelper.toString(document))), this, "toHashMap()");
        }
        hashMap.put(NameSpaceRequestParamData.DOCUMENT, document);
        return hashMap;
        }
    }
}

