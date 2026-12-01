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

    public class SpinnerAI : BasicAI
    {
        public bool isEven;
        public int32[] direction;
    

        public this(int32[] direction, AllBinaryLayer ownerLayerInterface, GameInput gameInput) : base(ownerLayerInterface, gameInput)
        {
        
        this.direction = direction;
        }
    

        public override void processAI(AllBinaryLayerManager allBinaryLayerManager)
        {
        if (this.isEven)
        {
            base.processKeyAI(this.direction[0]);
            this.isEven = false;
        }
        else
        {
            base.processKeyAI(Canvas.KEY_NUM1);
            this.isEven = true;
        }
        }
    }
}

