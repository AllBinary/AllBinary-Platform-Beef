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

    public class RandomTranslation
    {

        public this()
        {
        }
    

        public static BasicArrayList getInstance(BasicArrayList vector, int32 howMuch)
        {
        MyRandomFactory myRandomFactory = MyRandomFactory.getInstance();
        int32 x = -((myRandomFactory.getNextInt(howMuch)));
        int32 y = myRandomFactory.getNextInt(howMuch);
        BasicGraphicsPipeline graphicsPipe = new BasicGraphicsPipeline(vector);
        graphicsPipe.createMatrix();
        graphicsPipe.translate(x, y);
        return graphicsPipe.getMatrix();
        }
    }
}

