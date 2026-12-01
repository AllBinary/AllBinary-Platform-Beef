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

    public class KeyPressesAIFactory : ArtificialIntelligenceInterfaceFactoryInterface
    {

        public this()
        {
        }
    

        public virtual ArtificialIntelligenceInterface getInstance(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
        {
        bool isSingleKeyProcessing = InputFeatureFactory.getInstance().isSingleKeyProcessing();
        if (isSingleKeyProcessing)
        {
            return new KeyPressesAI(hashtable, ownerLayerInterface, gameInput);
        }
        else
        {
            return new MultiKeyPressesAI(hashtable, ownerLayerInterface, gameInput);
        }
        }
    }
}

