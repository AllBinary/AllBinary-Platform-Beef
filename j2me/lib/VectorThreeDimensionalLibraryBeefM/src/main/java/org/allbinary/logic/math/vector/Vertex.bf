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

    public class Vertex
    {
        public BasicDecimal x;
        public BasicDecimal y;
        public BasicDecimal z;

        public void jfields_Vertex()
        {
            this.x = new BasicDecimal(0);
            this.y = new BasicDecimal(0);
            this.z = new BasicDecimal(0);
        }
    

        public this()
        {
            this.jfields_Vertex();
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        PositionStrings positionStrings = PositionStrings.getInstance();
        stringBuffer.append_(positionStrings.X_LABEL);
        stringBuffer.append_(JR.toString(this.x));
        stringBuffer.append_(CommonSeps.getInstance().SPACE);
        stringBuffer.append_(positionStrings.Y_LABEL);
        stringBuffer.append_(JR.toString(this.y));
        stringBuffer.append_(CommonSeps.getInstance().SPACE);
        stringBuffer.append_(positionStrings.Z_LABEL);
        stringBuffer.append_(JR.toString(this.z));
        return JR.toString(stringBuffer);
        }
    }
}

