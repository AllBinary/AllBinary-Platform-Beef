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

    public class AngleIncrementInfoFactory
    {
        public AngleIncrementInfo[] angleIncrementInfo;
        public static AngleIncrementInfoFactory instance;

        static this()
        {
            AngleIncrementInfoFactory.instance = new AngleIncrementInfoFactory();
        }

        public this()
        {
            this.jfields_AngleIncrementInfoFactory();
        }

        public void jfields_AngleIncrementInfoFactory()
        {
            this.angleIncrementInfo = new AngleIncrementInfo[((int32)(AngleFactory.getInstance().TOTAL_ANGLE))];
        }
    

        public static AngleIncrementInfoFactory getInstance()
        {
        return AngleIncrementInfoFactory.instance;
        }
    

        public virtual AngleIncrementInfo getAt(int16 angleIncrement)
        {
        int32 halfAngleIncrement = ((((int32)(angleIncrement))) >> 1);
        AngleIncrementInfo angleIncrementInfo = null;
        AngleIncrementInfo angleIncrementInfoCanBeNull = this.angleIncrementInfo[halfAngleIncrement];
        if (angleIncrementInfoCanBeNull == null)
        {
            angleIncrementInfo = new AngleIncrementInfo(angleIncrement);
            this.angleIncrementInfo[halfAngleIncrement] = angleIncrementInfo;
            return angleIncrementInfo;
        }
        else
        {
            angleIncrementInfo = angleIncrementInfoCanBeNull;
        }
        return angleIncrementInfo;
        }
    }
}

