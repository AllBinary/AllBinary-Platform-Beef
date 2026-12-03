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

    public class UsersView : HttpStoreComponentView, DomNodeInterface
    {
        public LogUtil logUtil;
        public BasicArrayList userVector;

        public void jfields_UsersView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_UsersView();
        
        }
    

        public virtual Node toXmlNode(Document document)
        {
        {
            Node usersNode = document.createElement(UsersData.NAME);
            int32 size = this.userVector.size();
            for (int32 index = 0; index < size; index++)
            {
                User userInterface = ((User)(Object)(this.userVector.get(index)));
                if (userInterface != null)
                {
                    Node node = new UserDomNode(userInterface).toXmlNode(document);
                    usersNode.appendChild(node);
                }
                else
                {
                    this.logUtil.putF("UserHelper", this, "toXmlNode");
                }
            }
            return usersNode;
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

