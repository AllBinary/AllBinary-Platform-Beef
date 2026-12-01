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

    public class ArtificialIntelligence : ArtificialIntelligenceInterface
    {
        public const int32 AI_ID = 2;
        public static ArtificialIntelligence instance;

        static this()
        {
            ArtificialIntelligence.instance = new ArtificialIntelligence();
        }
    

        public static ArtificialIntelligence getInstance()
        {
        return ArtificialIntelligence.instance;
        }
    

        public this()
        {
        }
    

        public virtual void processAI(AllBinaryLayerManager layerManager)
        {
        }
    

        public virtual int32 getId()
        {
        return 1;
        }
    }
}

