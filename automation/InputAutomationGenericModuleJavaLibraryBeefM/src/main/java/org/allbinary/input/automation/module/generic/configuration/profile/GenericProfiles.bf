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

    public class GenericProfiles : DomNodeInterface, DomDocumentMappingInterface
    {
        public LogUtil logUtil;
        public HashMap hashMap;
        public DefaultListModelHelper profilesDefaultListModelHelper;
        public String fileName;
        public const String DEFAULT_PROFILES_PATH = "./modules/configs/profiles/";
        public static String DEFAULT_PROFILE_ACTIONS_PATH;
        public static String DEFAULT_FILE;

        static this()
        {
            GenericProfiles.DEFAULT_PROFILE_ACTIONS_PATH = JR.cat(JR.str(GenericProfiles.DEFAULT_PROFILES_PATH), "actions/");
            GenericProfiles.DEFAULT_FILE = JR.cat(JR.str(GenericProfiles.DEFAULT_PROFILES_PATH), "profiles.xml");
        }

        public void jfields_GenericProfiles()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(String fileName)
        {
            this.jfields_GenericProfiles();
        this.fileName = fileName;
        this.profilesDefaultListModelHelper = new DefaultListModelHelper();
        this.hashMap = StdUtil.getInstance().createHashMap();
        if (new File(fileName).isFile())
        {
            int8[] bytes = new int8[100000];
            FileInputStream idFile = new FileInputStream(fileName);
            int32 length = idFile.read(bytes);
            String data = JString.newString(bytes);
            int32 endIndex = JString.lastIndexOf(data, (int32)(((char16)'>')));
            Document document = DomDocumentHelper.create(JString.substring(data, 0, endIndex + 1));
            NodeList nodeList = document.getElementsByTagName(GenericProfilesData.NAME);
            this.logUtil.putF(JR.cat("Number Of Profiles Specified: ", JR.str(nodeList.getLength())), this, "Contructor");
            if (nodeList != null)
            {
                this.initProfiles(nodeList.item(0));
            }
            else
            {
                { JR.Throw(new JException(JR.cat(JR.str(GenericProfileActionData.NAME), " Name Node Node Children"))); return; }
            }
            this.logUtil.putF(JR.cat(JR.cat("Loaded: ", JR.str(this.hashMap.size())), " Configuration Profile Actions"), this, "Contructor");
        }
        else
        {
            this.logUtil.putF(JR.cat("No Generic Profile: ", JR.str(fileName)), this, "Contructor");
        }
        this.getDefaultListModelHelper().initDefaultModelList();
        }
    

        public void initProfiles(Node node)
        {
        NodeList nodeList = node.getChildNodes();
        for (int32 index = 0; index < nodeList.getLength(); index++)
        {
            Node profileNameNode = nodeList.item(index);
            if (profileNameNode.getNodeName().compareTo(GenericProfileData.NAME) == 0)
            {
                GenericProfile genericProfile = new GenericProfile(profileNameNode);
                this.hashMap.put(genericProfile.getName(), genericProfile);
                this.getDefaultListModelHelper().add(genericProfile.getName());
            }
        }
        }
    

        public virtual DefaultListModelHelper getDefaultListModelHelper()
        {
        return this.profilesDefaultListModelHelper;
        }
    

        public virtual GenericProfile get(String name)
        {
        GenericProfile genericProfile = ((GenericProfile)(Object)(this.hashMap.get(name)));
        if (genericProfile == null)
        {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(JR.cat(JR.cat(JR.cat("No Generic Profile Named: ", JR.str(name)), " availability was: "), JR.str(this.hashMap)), this, commonStrings.GET);
        }
        return genericProfile;
        }
    

        public virtual void add(String name)
        {
        this.hashMap.put(name, new GenericProfile(name));
        this.getDefaultListModelHelper().add(name);
        this.getDefaultListModelHelper().initDefaultModelList();
        this.save();
        }
    

        public virtual void remove(String name)
        {
        this.hashMap.remove(name);
        this.getDefaultListModelHelper().remove(name);
        this.getDefaultListModelHelper().initDefaultModelList();
        this.save();
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node node = document.createElement(GenericProfilesData.NAME);
        Set set = this.hashMap.keySet();
        Object[] nameArray = set.toArray();
        int32 size = ((int32)nameArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            GenericProfile genericProfile = ((GenericProfile)(Object)(this.hashMap.get(((String)(Object)(nameArray[index])))));
            node.appendChild(genericProfile.toXmlNode(document));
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
    

        public virtual void save()
        {
        FileOutputStream idFile = new FileOutputStream(this.fileName);
        DataOutputStream idOutData = new DataOutputStream(idFile);
        String documentString = XmlDocumentHelper.toString(this.toXmlDoc());
        idOutData.writeBytes(documentString);
        }
    }
}

