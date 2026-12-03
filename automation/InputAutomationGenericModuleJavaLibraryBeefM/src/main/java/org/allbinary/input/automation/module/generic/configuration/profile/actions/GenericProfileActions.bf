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

    public class GenericProfileActions : DomNodeInterface, DomDocumentMappingInterface
    {
        public LogUtil logUtil;
        public CommonDataFileStrings commonFileStrings;
        public String name;
        public GenericProfileActionsJPanel genericProfileActionsJPanel;
        public DefaultListModelHelper actionsDefaultListModelHelper;
        public HashMap hashMap;
        public static String DEFAULT_PROFILE_ACTIONS_PATH;

        static this()
        {
            GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH = JR.cat(JR.str(GenericProfiles.DEFAULT_PROFILES_PATH), "actions/");
        }

        public void jfields_GenericProfileActions()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonFileStrings = CommonDataFileStrings.getInstance();
        }
    

        public this(GenericProfileActionsJPanel genericProfileActionsJPanel, String name)
        {
            this.jfields_GenericProfileActions();
        this.setName(name);
        this.init(genericProfileActionsJPanel);
        this.load();
        }
    

        public this(GenericProfileActionsJPanel genericProfileActionsJPanel, AbPath abPath, String name)
        {
            this.jfields_GenericProfileActions();
        this.setName(name);
        this.init(genericProfileActionsJPanel);
        this.load();
        }
    

        public this(GenericProfileActionsJPanel genericProfileActionsJPanel, FileInputStream fileInputStream, String name)
        {
            this.jfields_GenericProfileActions();
        this.setName(name);
        this.init(genericProfileActionsJPanel);
        this.fileInit(fileInputStream);
        }
    

        public void init(GenericProfileActionsJPanel genericProfileActionsJPanel)
        {
        this.setGenericProfileActionsJPanel(genericProfileActionsJPanel);
        this.actionsDefaultListModelHelper = new DefaultListModelHelper();
        this.setHashMap(new HashMap());
        }
    

        public virtual void save()
        {
        FileOutputStream idFile = new FileOutputStream(JR.cat(JR.cat(JR.str(GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH), JR.str(this.getName())), JR.str(this.commonFileStrings._XML)));
        DataOutputStream idOutData = new DataOutputStream(idFile);
        idOutData.writeBytes(XmlDocumentHelper.toString(this.toXmlDoc()));
        }
    

        public virtual File getFile(String name)
        {
        String fileName = JR.cat(JR.cat(JR.str(GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH), JR.str(name)), JR.str(this.commonFileStrings._XML));
        return new File(fileName);
        }
    

        public void load()
        {
        File file = this.getFile(this.getName());
        if (file.isFile())
        {
            FileInputStream idFile = new FileInputStream(file);
            this.fileInit(idFile);
        }
        else
        {
            this.logUtil.putF(JR.cat("No Profile: ", JR.str(file.getAbsolutePath())), this, "Contructor");
        }
        }
    

        public void fileInit(FileInputStream fileInputStream)
        {
        int8[] bytes = new int8[100000];
        int32 length = fileInputStream.read(bytes);
        String data = JString.newString(bytes);
        int32 endIndex = JString.lastIndexOf(data, (int32)(((char16)'>')));
        Document document = DomDocumentHelper.create(JString.substring(data, 0, endIndex + 1));
        NodeList nameNodeList = document.getElementsByTagName(GenericProfileActionsData.NAME);
        this.logUtil.putF(JR.cat("Number Of Profiles Specified: ", JR.str(nameNodeList.getLength())), this, "Contructor");
        for (int32 index = 0; index < nameNodeList.getLength(); index++)
        {
            Node node = nameNodeList.item(index);
            NodeList nodeList = node.getChildNodes();
            if (nodeList != null)
            {
                this.initActions(nodeList);
            }
            else
            {
                { JR.Throw(new JException(JR.cat(JR.str(GenericProfileActionData.NAME), " Name Node Node Children"))); return; }
            }
        }
        this.logUtil.putF(JR.cat(JR.cat("Loaded: ", JR.str(this.getHashMap().size())), " Configuration Profile Action(s)"), this, "Contructor");
        this.getDefaultListModelHelper().initDefaultModelList();
        }
    

        public void initActions(NodeList nodeList)
        {
        for (int32 index = 0; index < nodeList.getLength(); index++)
        {
            Node actionNode = nodeList.item(index);
            if (actionNode != null)
            {
                GenericProfileAction genericConfigurationProfileAction = new GenericProfileAction(this.getGenericProfileActionsJPanel().getGenericProfileActionJPanel(), actionNode);
                this.getHashMap().put(genericConfigurationProfileAction.getName(), genericConfigurationProfileAction);
                this.getDefaultListModelHelper().add(genericConfigurationProfileAction.getName());
            }
            else
            {
                { JR.Throw(new JException(JR.cat(JR.str(GenericProfileActionData.NAME), " Node Null"))); return; }
            }
        }
        }
    

        public virtual DefaultListModelHelper getDefaultListModelHelper()
        {
        return this.actionsDefaultListModelHelper;
        }
    

        public virtual GenericProfileAction getAction(String string_)
        {
        return ((GenericProfileAction)(Object)(this.getHashMap().get(string_)));
        }
    

        public virtual void add(String name)
        {
        GenericProfileAction genericProfileAction = new GenericProfileAction(name);
        this.getHashMap().put(genericProfileAction.getName(), genericProfileAction);
        this.getDefaultListModelHelper().add(genericProfileAction.getName());
        this.getDefaultListModelHelper().initDefaultModelList();
        this.save();
        }
    

        public virtual void remove(String name)
        {
        this.getHashMap().remove(name);
        this.getDefaultListModelHelper().remove(name);
        this.getDefaultListModelHelper().initDefaultModelList();
        this.save();
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        this.logUtil.putF(JR.cat("HashMap: ", JR.str(JR.toString(hashMap))), this, "toHashMap()");
        return hashMap;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node node = document.createElement(GenericProfileActionsData.NAME);
        Set set = this.getHashMap().keySet();
        Object[] actionNameArray = set.toArray();
        int32 size = ((int32)actionNameArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            String nextActionName = ((String)(Object)(actionNameArray[index]));
            GenericProfileAction nextGenericProfileAction = ((GenericProfileAction)(Object)(this.getAction(nextActionName)));
            node.appendChild(nextGenericProfileAction.toXmlNode(document));
        }
        return node;
        }
    

        public virtual Document toXmlDoc()
        {
        Document document = DomDocumentHelper.create();
        Node node = this.toXmlNode(document);
        document.appendChild(node);
        return document;
        }
    

        public virtual GenericProfileActionsJPanel getGenericProfileActionsJPanel()
        {
        return this.genericProfileActionsJPanel;
        }
    

        public virtual void setGenericProfileActionsJPanel(GenericProfileActionsJPanel genericProfileActionsJPanel)
        {
        this.genericProfileActionsJPanel = genericProfileActionsJPanel;
        }
    

        public virtual HashMap getHashMap()
        {
        return this.hashMap;
        }
    

        public virtual void setHashMap(HashMap hashMap)
        {
        this.hashMap = hashMap;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual void setName(String name)
        {
        this.name = name;
        }
    }
}

