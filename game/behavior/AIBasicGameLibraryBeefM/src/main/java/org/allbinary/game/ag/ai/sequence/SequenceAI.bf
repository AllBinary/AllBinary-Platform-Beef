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

    public class SequenceAI : ArrayAI
    {
        public int32 index;
        public const String SEQUENCE_AI = "Sequence AI";
    

        public this(ArtificialIntelligenceInterface[] artificialIntelligenceInterfaceArray, AllBinaryLayer ownerLayerInterface, GameInput gameInput) : base(artificialIntelligenceInterfaceArray, ownerLayerInterface, gameInput)
        {
        
        }
    

        public override void processAI(AllBinaryLayerManager allBinaryLayerManager)
        {
        this.getArtificialIntelligenceInterface()[this.index].processAI(allBinaryLayerManager);
        }
    

        public virtual void next()
        {
        this.index++;
        ArtificialIntelligenceInterface artificialIntelligenceInterface = this.getSelectedArtificialIntelligenceInterface();
        if (artificialIntelligenceInterface.getId() == ArtificialIntelligence.AI_ID)
        {
            ArtificialIntelligenceTransitionInterface artificialIntelligenceTransitionInterface = ((ArtificialIntelligenceTransitionInterface)(Object)(artificialIntelligenceInterface));
            artificialIntelligenceTransitionInterface.transition();
        }
        }
    

        public virtual int32 getIndex()
        {
        return this.index;
        }
    

        public virtual void setIndex(int32 index)
        {
        this.index = index;
        }
    

        public virtual ArtificialIntelligenceInterface getSelectedArtificialIntelligenceInterface()
        {
        return this.getArtificialIntelligenceInterface()[this.index];
        }
    

        public override String getName()
        {
        return SequenceAI.SEQUENCE_AI;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(base.toString());
        stringBuffer.append_(" Selected AI: ");
        stringBuffer.append_(StringUtil.getInstance().toString(this.getSelectedArtificialIntelligenceInterface()));
        return JR.toString(stringBuffer);
        }
    }
}

