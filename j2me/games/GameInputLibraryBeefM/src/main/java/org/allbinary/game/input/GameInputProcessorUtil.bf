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

    public class GameInputProcessorUtil
    {

        public this()
        {
        }
    

        public static void init(GameInputProcessor[] inputProcessorArray)
        {
        GameInputProcessor noInputProcessor = GameInputProcessor.getInstance();
        int32 total = InputFactory.getInstance().MAX;
        for (int32 index = 0; index < total; index++)
        {
            GameInputProcessor inputProcessorCanBeNull = inputProcessorArray[index];
            if (inputProcessorCanBeNull == null)
            {
                inputProcessorArray[index] = noInputProcessor;
            }
        }
        }
    }
}

