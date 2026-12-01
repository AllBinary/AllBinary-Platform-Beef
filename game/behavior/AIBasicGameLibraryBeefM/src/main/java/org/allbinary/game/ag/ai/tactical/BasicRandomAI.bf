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

    public class BasicRandomAI : BasicAI
    {
        public int32 i_random;
        public InputProbability inputProbability;
        public Visitor visitor;
        public int32[] keyArray;
        public MyRandomFactory myRandomFactory;

        public void jfields_BasicRandomAI()
        {
            this.i_random = 0;
            this.keyArray = new int32[] (Canvas.UP, Canvas.DOWN, Canvas.LEFT, Canvas.RIGHT, Canvas.KEY_NUM1, Canvas.KEY_NUM7, Canvas.KEY_NUM9);
            this.myRandomFactory = MyRandomFactory.getInstance();
        }
    

        public this(AllBinaryLayer ownerLayerInterface, GameInput gameInput, InputProbability inputProbability, Visitor visitor) : base(ownerLayerInterface, gameInput)
        {
            this.jfields_BasicRandomAI();
        
        this.inputProbability = inputProbability;
        this.visitor = visitor;
        }
    

        public override void processAI(AllBinaryLayerManager allBinaryLayerManager)
        {
        if (this.inputProbability.getTimeDelayHelper().isTime(GameTickTimeDelayHelperFactory.getInstance().startTime))
        {
            this.i_random = this.myRandomFactory.getAbsoluteNextInt(this.inputProbability.getMax());
            bool repeat_ = false;
            Object[] repeatLikelyhoodIntegerArray = this.inputProbability.getRepeatLikelyhoodIntegerArray();
            if ((this.getLastKey() != (-1)) && (repeatLikelyhoodIntegerArray[this.getLastKey()].intValue() >= this.i_random))
            {
                repeat_ = true;
            }
            if (!(repeat_))
            {
                Object[][] likelyhoodIntegerArray = this.inputProbability.getLikelyhoodIntegerArray();
                this.i_random = this.myRandomFactory.getAbsoluteNextInt(this.inputProbability.getMax());
                int32 size = ((int32)this.keyArray.Count);
                Object[] likelyhoodIntegerKeyArray = null;
                for (int32 index = 0; index < size; index++)
                {
                    int32 key = this.keyArray[index];
                    likelyhoodIntegerKeyArray = likelyhoodIntegerArray[key];
                    if ((((int32)likelyhoodIntegerArray.Count) >= key) && (likelyhoodIntegerKeyArray[0] != null))
                    {
                        if ((this.i_random >= likelyhoodIntegerKeyArray[0].intValue()) && (this.i_random < likelyhoodIntegerKeyArray[1].intValue()))
                        {
                            this.setLastKey(key);
                            break;
                        }
                    }
                }
            }
            this.visitor.visit(this);
        }
        }
    }
}

