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

    public class NumberLayersSequenceAI : SequenceAI
    {
        public int32 numberOfLayersLeft;
    

        public this(int32 numberOfEnemiesLeft, ArtificialIntelligenceInterface[] artificialIntelligenceInterface, AllBinaryLayer ownerLayerInterface, GameInput gameInput) : base(artificialIntelligenceInterface, ownerLayerInterface, gameInput)
        {
        
        this.numberOfLayersLeft = numberOfEnemiesLeft;
        }
    

        public override void processAI(AllBinaryLayerManager allBinaryLayerManager)
        {
        if (this.getIndex() == 0)
        {
            if (allBinaryLayerManager.getSize() < this.numberOfLayersLeft)
            {
                this.setIndex(1);
            }
        }
        base.processAI(allBinaryLayerManager);
        }
    }
}

