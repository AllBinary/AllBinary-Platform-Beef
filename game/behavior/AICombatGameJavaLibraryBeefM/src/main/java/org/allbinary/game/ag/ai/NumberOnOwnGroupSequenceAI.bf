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

    public class NumberOnOwnGroupSequenceAI : SequenceAI
    {
        public Object[] numberOnSameTeam;
    

        public this(Object[] numberOnSameTeam, ArtificialIntelligenceInterface[] artificialIntelligenceInterface, AllBinaryLayer ownerLayerInterface, GameInput gameInput) : base(artificialIntelligenceInterface, ownerLayerInterface, gameInput)
        {
        
        this.numberOnSameTeam = numberOnSameTeam;
        }
    

        public override void processAI(AllBinaryLayerManager allBinaryLayerManager)
        {
        AllBinaryLayer layerInterface = this.getOwnerLayerInterface();
        int32 index = this.getIndex();
        if (((int32)this.numberOnSameTeam.Count) > index)
        {
            int32 size = GroupLayerManagerListener.getInstance().getGroupSizeFromInterface(layerInterface);
            if (this.numberOnSameTeam[index].intValue() > size)
            {
                this.next();
            }
        }
        base.processAI(allBinaryLayerManager);
        }
    }
}

