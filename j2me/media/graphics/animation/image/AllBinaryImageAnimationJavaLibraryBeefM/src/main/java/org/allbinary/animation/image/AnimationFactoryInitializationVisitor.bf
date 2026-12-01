// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class AnimationFactoryInitializationVisitor
    {
        public int32 width;
        public int32 height;
        public int32 dx;
        public int32 dy;
        public int32 originalDx;
        public int32 originalDy;

        public this()
        {
        }
    

        public virtual void visit()
        {
        }
    

        public override String toString()
        {
        CommonSeps commonSeps = CommonSeps.getInstance();
        CommonLabels commonLabels = CommonLabels.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(PositionStrings.getInstance().DX_LABEL).appendfloat(((float)(this.dx)));
        stringBuffer.append_(PositionStrings.getInstance().DY_LABEL).appendfloat(((float)(this.dy)));
        stringBuffer.append_(commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(this.width);
        stringBuffer.append_(commonSeps.SPACE);
        stringBuffer.append_(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(this.height);
        return JR.toString(stringBuffer);
        }
    }
}

