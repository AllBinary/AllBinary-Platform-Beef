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

    public class RandomPatrolFlockingFiringAIFactory : ArtificialIntelligenceInterfaceFactoryInterface
    {

        public this()
        {
        }
    

        public virtual ArtificialIntelligenceInterface getInstance(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
        {
        ArtificialIntelligenceInterface[] artificialIntelligenceInterface = new ArtificialIntelligenceInterface[2];
        artificialIntelligenceInterface[0] = new RandomPatrolAI(hashtable, ownerLayerInterface, gameInput);
        artificialIntelligenceInterface[1] = new TimedFireAI(1800, ownerLayerInterface, gameInput);
        return new ArrayAI(artificialIntelligenceInterface, ownerLayerInterface, gameInput);
        }
    }
}

