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

    public class FtpConfigurationView : DomNodeInterface
    {
        public FtpConfigurationInterface ftpConfigurationInterface;
    

        public this(Node node)
        {
        this.setFtpConfigurationInterface(((FtpConfigurationInterface)(Object)(new FtpConfiguration())));
        NodeList chileNodeList = node.getChildNodes();
        String server = DomNodeHelper.getTextNodeValue(FtpConfigurationData.SERVER, chileNodeList);
        this.getFtpConfigurationInterface().setServer(server);
        String userName = DomNodeHelper.getTextNodeValue(FtpConfigurationData.USERNAME, chileNodeList);
        this.getFtpConfigurationInterface().setUserName(userName);
        String password = DomNodeHelper.getTextNodeValue(FtpConfigurationData.PASSWORD, chileNodeList);
        this.getFtpConfigurationInterface().setPassword(password);
        String path = DomNodeHelper.getTextNodeValue(FtpConfigurationData.PATH, chileNodeList);
        this.getFtpConfigurationInterface().setPath(path);
        }
    

        public this(FtpConfigurationInterface ftpConfigurationInterface)
        {
        this.setFtpConfigurationInterface(ftpConfigurationInterface);
        }
    

        public virtual Node toXmlNode(Document document)
        {
        FtpConfigurationMapping ftpConfigurationMapping = new FtpConfigurationMapping(this.getFtpConfigurationInterface());
        HashMap hashMap = ftpConfigurationMapping.toHashMap();
        Node node = ModDomHelper.createNameValueNodes(document, FtpConfigurationData.NAME, hashMap);
        return node;
        }
    

        public virtual FtpConfigurationInterface getFtpConfigurationInterface()
        {
        return this.ftpConfigurationInterface;
        }
    

        public virtual void setFtpConfigurationInterface(FtpConfigurationInterface ftpConfigurationInterface)
        {
        this.ftpConfigurationInterface = ftpConfigurationInterface;
        }
    }
}

