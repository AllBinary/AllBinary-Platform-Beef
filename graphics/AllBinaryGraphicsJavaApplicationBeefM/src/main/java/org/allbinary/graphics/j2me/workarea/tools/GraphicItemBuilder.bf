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

    public class GraphicItemBuilder
    {
    

        public this()
        {
        }
    

        public static GraphicItemInterface getInstance(Node node)
        {
        String graphicItemName = node.getNodeName();
        if (JString.compareTo(graphicItemName, PointsDomUtil.getInstance().LINES) == 0)
        {
            return new LinesGraphicItem(node);
        }
        else
        {
            { JR.Throw(new JException(JR.cat("Graphic Item Does Not Exist: ", JR.str(graphicItemName)))); return default; }
        }
        }
    }
}

