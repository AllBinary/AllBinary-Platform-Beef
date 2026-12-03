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

    public class DiveAndDirectionalTrackingAIFactory : ArtificialIntelligenceInterfaceFactoryInterface
    {

        public this()
        {
        }
    

        public virtual ArtificialIntelligenceInterface getInstance(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
        {
        Object visitorCanBeNull = hashtable.get(((Object)(BasicAI.AI_VISITOR)));
        if (visitorCanBeNull == null)
        {
            visitorCanBeNull = ThrustAIVisitorFactory.getInstance();
        }
        ABHashtable hashtable2 = new BasicProbabilityAIDataFactory().getInstance();
        hashtable2.put(BasicAI.AI_VISITOR, LastKeyAIVisitorFactory.getInstance());
        ArtificialIntelligenceInterface artificialIntelligenceInterface = new BasicRandomAIFactory().getInstance(hashtable2, ownerLayerInterface, gameInput);
        return new DiveAndDirectionalTrackingAI(ownerLayerInterface, artificialIntelligenceInterface, gameInput, ((Visitor)(Object)(visitorCanBeNull)));
        }
    }
}

