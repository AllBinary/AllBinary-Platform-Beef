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

    public class CategoryUtil
    {
    

        public this()
        {
        }
    

        public static int32 getPathLevel(AbPath categoryPath)
        {
        int32 count = StringUtils.countMatches(JR.toString(categoryPath), AbPathData.getInstance().SEPARATOR);
        return count;
        }
    

        public static String getNameFromNode(Node node)
        {
        NamedNodeMap attributes = node.getAttributes();
        Attr attrNode = ((Attr)(Object)(attributes.getNamedItem(CategoryData.getInstance().LABEL)));
        if (attrNode != null)
        {
            return attrNode.getValue();
        }
        else
        {
            Node labelNode = DomSearchHelper.getNodeNoThrow(CategoryData.getInstance().LABEL, node.getChildNodes());
            if (labelNode != null)
            {
                return DomNodeHelper.getTextNodeValue(labelNode);
            }
        }
        return StringUtil.getInstance().EMPTY_STRING;
        }
    }
}

