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

    public class CssElementsValidationFactory
    {
    

        public this()
        {
        }
    

        public static BasicArrayList getInstance(BasicArrayList cssElementStyleNodeList)
        {
        BasicArrayList styles = new BasicArrayListD();
        int32 size = cssElementStyleNodeList.size();
        Node cssElementStyleNode = null;
        ValidationInterface cssValidationInterface = null;
        for (int32 index = 0; index < size; index++)
        {
            cssElementStyleNode = ((Node)(Object)(cssElementStyleNodeList.get(index)));
            cssValidationInterface = ((ValidationInterface)(Object)(CssElementValidationFactory.getInstance(cssElementStyleNode)));
            styles.add(cssValidationInterface);
        }
        return styles;
        }
    

        public static BasicArrayList getInstance(HashMap hashMap)
        {
        BasicArrayList styles = new BasicArrayListD();
        return styles;
        }
    }
}

