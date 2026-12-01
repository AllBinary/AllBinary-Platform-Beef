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

    public class MagicGameObject : MeteredGameObject, MagicGameObjectInterface
    {
        public String MP_LABEL;

        public void jfields_MagicGameObject()
        {
            this.MP_LABEL = "MP:";
        }
    

        public this(BufferedImage[] bufferedImage, Object minX, Object maxX, Object y) : base(bufferedImage, minX, maxX, y)
        {
            this.jfields_MagicGameObject();
        
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(CommonSeps.getInstance().NEW_LINE);
        stringBuffer.append_(this.MP_LABEL);
        stringBuffer.append_(base.toString());
        return JR.toString(stringBuffer);
        }
    }
}

