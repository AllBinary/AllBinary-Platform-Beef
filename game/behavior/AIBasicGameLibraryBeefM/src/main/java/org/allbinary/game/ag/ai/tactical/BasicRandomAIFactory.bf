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

    public class BasicRandomAIFactory : ArtificialIntelligenceInterfaceFactoryInterface
    {

        public this()
        {
        }
    

        public virtual ArtificialIntelligenceInterface getInstance(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
        {
        Visitor visitor = ((Visitor)(Object)(hashtable.get(((Object)(BasicAI.AI_VISITOR)))));
        if (visitor == null)
        {
            { JR.Throw(new JException("No Visitor Provided")); return default; }
        }
        InputProbability inputProbability = ((InputProbability)(Object)(hashtable.get(((Object)(InputProbability.INPUT_PROBABILITY)))));
        return new BasicRandomAI(ownerLayerInterface, gameInput, inputProbability, visitor);
        }
    }
}

