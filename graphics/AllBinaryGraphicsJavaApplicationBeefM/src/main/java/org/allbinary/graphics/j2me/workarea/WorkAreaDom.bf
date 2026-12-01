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

    public class WorkAreaDom
    {
        public String name;
        public BasicArrayList canvasNodeList;
        public const String WORKAREA = "workArea";
        public const String NAME = "name";
        public const String FRAMES = "frames";
    

        public this(Document document)
        {
        NodeList workAreaNodeList = document.getElementsByTagName(WorkAreaDom.WORKAREA);
        if (workAreaNodeList != null)
        {
            int32 numberOfworkAreas = workAreaNodeList.getLength();
            if (numberOfworkAreas == 1)
            {
                int32 numberOfNodes = workAreaNodeList.getLength();
                Node nameNode = DomHelper.getInstance().searchNodeList(WorkAreaDom.NAME, workAreaNodeList.item(0).getChildNodes());
                Node nameTextNode = nameNode.getFirstChild();
                this.name = nameTextNode.getNodeValue();
            }
            else
            {
                { JR.Throw(new JException(JR.cat("Wrong Number of WorkAreas: ", JR.str(numberOfworkAreas)))); return; }
            }
            this.canvasNodeList = DomHelper.getInstance().getChildrenWithoutTextNodes(WorkAreaDom.FRAMES, workAreaNodeList.item(0).getChildNodes());
        }
        else
        {
            { JR.Throw(new JException("workArea Node Not Found")); return; }
        }
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual BasicArrayList getCanvasNodes()
        {
        return this.canvasNodeList;
        }
    }
}

