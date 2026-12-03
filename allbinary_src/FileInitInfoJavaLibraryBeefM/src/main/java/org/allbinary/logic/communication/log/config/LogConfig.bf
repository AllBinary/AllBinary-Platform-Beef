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

    public class LogConfig
    {
        public bool isEnabled;
        public String name;
        public String description;
        public String path;
        public String fileName;
    

        public this(String aName, String aDescription, String aPath, String aFileName)
        {
        this.isEnabled = false;
        this.name = aName;
        this.description = aDescription;
        this.path = aPath;
        this.fileName = aFileName;
        }
    

        public this(Node node)
        {
        Node enabledValueNode = DomSearchHelper.getNode(EntryData.getInstance().ENABLE, node.getChildNodes());
        String isEnabledString = DomNodeHelper.getTextNodeValue(enabledValueNode);
        this.isEnabled = BooleanUtil.getInstance().getFromString(isEnabledString);
        LogConfigData logConfigData = LogConfigData.getInstance();
        Node nameValueNode = DomSearchHelper.getNode(logConfigData.NAME, node.getChildNodes());
        this.name = DomNodeHelper.getTextNodeValue(nameValueNode);
        Node descriptionValueNode = DomSearchHelper.getNode(logConfigData.DESCRIPTION, node.getChildNodes());
        this.description = DomNodeHelper.getTextNodeValue(descriptionValueNode);
        Node fileValueNode = DomSearchHelper.getNode(logConfigData.FILE, node.getChildNodes());
        this.fileName = DomNodeHelper.getTextNodeValue(fileValueNode);
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual bool isEnabled()
        {
        return this.isEnabled;
        }
    

        public virtual void enable()
        {
        this.isEnabled = true;
        }
    

        public virtual void disable()
        {
        this.isEnabled = false;
        }
    

        public virtual String getDescription()
        {
        return this.description;
        }
    

        public virtual String getFileName()
        {
        return this.fileName;
        }
    

        public virtual void setName(String value)
        {
        this.name = value;
        }
    

        public virtual void setDescription(String value)
        {
        this.description = value;
        }
    

        public virtual void setPath(String value)
        {
        this.path = value;
        }
    

        public virtual void setFileName(String value)
        {
        this.fileName = value;
        }
    

        public Document getDoc()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(URLGLOBALS.getWebappPath());
        stringBuffer.append_(PATH_GLOBALS.getInstance().INIT_PATH);
        stringBuffer.append_(this.getFileName());
        AbFile file = AbFile.createAbFile(JR.toString(stringBuffer));
        Document document = DomDocumentHelper.create(new AbFileLocalInputStream(file));
        return document;
        }
    

        public virtual BasicArrayList getTypeVector()
        {
        BasicArrayList logKeyVector = new BasicArrayListD();
        Document document = this.getDoc();
        NodeList logConfigTypesNodeList = document.getElementsByTagName(LogConfigTypesData.getInstance().NAME);
        Node logConfigTypesNode = logConfigTypesNodeList.item(0);
        BasicArrayList logConfigTypeNodeVector = DomSearchHelper.getAllNodes(LogConfigTypeData.getInstance().NAME, logConfigTypesNode.getChildNodes());
        int32 size = logConfigTypeNodeVector.size();
        for (int32 i = 0; i < size; i++)
        {
            Node node = ((Node)(Object)(logConfigTypeNodeVector.get(i)));
            LogConfigType logType = LogConfigTypes.getInstance(node);
            logKeyVector.add(logType);
        }
        return logKeyVector;
        }
    }
}

