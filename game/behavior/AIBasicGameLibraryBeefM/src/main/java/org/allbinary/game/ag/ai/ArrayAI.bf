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

    public class ArrayAI : BasicAI
    {
        public ArtificialIntelligenceInterface[] artificialIntelligenceInterfaceArray;
    

        public this(ArtificialIntelligenceInterface[] artificialIntelligenceInterface, AllBinaryLayer ownerLayerInterface, GameInput gameInput) : base(ownerLayerInterface, gameInput)
        {
        
        this.artificialIntelligenceInterfaceArray = artificialIntelligenceInterface;
        }
    

        public override void processAI(AllBinaryLayerManager allBinaryLayerManager)
        {
        int32 size = ((int32)this.artificialIntelligenceInterfaceArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            this.artificialIntelligenceInterfaceArray[index].processAI(allBinaryLayerManager);
        }
        }
    

        public virtual ArtificialIntelligenceInterface[] getArtificialIntelligenceInterface()
        {
        return this.artificialIntelligenceInterfaceArray;
        }
    }
}

