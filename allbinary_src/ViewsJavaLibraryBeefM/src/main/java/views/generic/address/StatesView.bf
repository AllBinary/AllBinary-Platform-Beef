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

    public class StatesView : DomNodeInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;

        public void jfields_StatesView()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_StatesView();
        }
    

        public virtual Node toXmlNode(Document document)
        {
        {
            Node node = document.createElement(StreetAddressData.STATES);
            String statesFile = JR.cat(JR.cat(JR.str(URLGLOBALS.getMainPath()), JR.str(FREEBLISKET_PATH_GLOBALS.getInstance().LINEDATAPATH)), "states.txt");
            LineReader lineReader = new LineReader(statesFile);
            while (lineReader.hasNext())
            {
                String option = lineReader.next();
                node.appendChild(ModDomHelper.createNameValueNodes(document, StreetAddressData.STATE, option));
            }
            return node;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "toXmlNode", e);
            }
            return null;
        }
        }
    }
}

