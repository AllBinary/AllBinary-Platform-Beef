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

    public class DomNodeListHelper
    {

        public this()
        {
        }
    

        public static BasicArrayList getVector(NodeList nodeList)
        {
        BasicArrayList vector = new BasicArrayListD();
        int32 size = nodeList.getLength();
        for (int32 index = 0; index < size; index++)
        {
            vector.add(DomNodeHelper.getTextNodeValue(nodeList.item(index)));
        }
        return vector;
        }
    }
}

