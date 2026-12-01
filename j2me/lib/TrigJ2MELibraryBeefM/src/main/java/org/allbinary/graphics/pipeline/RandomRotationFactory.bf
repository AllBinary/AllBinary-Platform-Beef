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

    public class RandomRotationFactory
    {
        public MyRandomFactory myRandomFactory;
        public AngleFactory angleFactory;
        public static RandomRotationFactory instance;

        static this()
        {
            RandomRotationFactory.instance = new RandomRotationFactory();
        }

        public this()
        {
            this.jfields_RandomRotationFactory();
        }

        public void jfields_RandomRotationFactory()
        {
            this.myRandomFactory = MyRandomFactory.getInstance();
            this.angleFactory = AngleFactory.getInstance();
        }
    

        public static RandomRotationFactory getInstance()
        {
        return RandomRotationFactory.instance;
        }
    

        public virtual BasicArrayList getInstanceList(BasicArrayList vector, int32 howMuch)
        {
        BasicGraphicsPipeline graphicsPipe = new BasicGraphicsPipeline(vector);
        graphicsPipe.createMatrix();
        graphicsPipe.rotateToAngle(this.angleFactory.getAt(this.getNextRandomAngle(howMuch)));
        return graphicsPipe.getMatrix();
        }
    

        public virtual int32 getNextRandomAngle(int32 howMuch)
        {
        return this.myRandomFactory.getNextInt(howMuch * 10);
        }
    }
}

