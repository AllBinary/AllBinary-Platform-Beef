// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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

    public class LayerUtil
    {
        public const String HASHTABLE = "Hashtable: ";

        public this()
        {
        }
    

        public static String toString(ABHashtable hashtable, int32 x, int32 y, int32 z)
        {
        CommonSeps commonSeps = CommonSeps.getInstance();
        PositionStrings positionStrings = PositionStrings.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(LayerUtil.HASHTABLE);
        stringBuffer.append_(StringUtil.getInstance().toString(hashtable));
        stringBuffer.append_(commonSeps.SPACE);
        stringBuffer.append_(positionStrings.X_LABEL);
        stringBuffer.appendint(x);
        stringBuffer.append_(commonSeps.SPACE);
        stringBuffer.append_(positionStrings.Y_LABEL);
        stringBuffer.appendint(y);
        stringBuffer.append_(commonSeps.SPACE);
        stringBuffer.append_(positionStrings.Z_LABEL);
        stringBuffer.appendint(z);
        return JR.toString(stringBuffer);
        }
    }
}

