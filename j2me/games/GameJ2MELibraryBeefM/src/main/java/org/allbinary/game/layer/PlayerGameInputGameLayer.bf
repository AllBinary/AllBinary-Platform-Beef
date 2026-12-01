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

    public class PlayerGameInputGameLayer : AllBinaryGameLayer, PlayerGameInputCompositeInterface
    {
        public PlayerGameInput playerGameInput;
    

        public this(int32 playerInputId) : base(StringUtil.getInstance().EMPTY_STRING, new Rectangle(PointFactory.getInstance().ZERO_ZERO, 0, 0), new StaticViewPosition(0, 0, 0))
        {
        
        this.playerGameInput = new PlayerGameInput(this.getGameKeyEventList(), new BasicArrayListD(), playerInputId);
        CanvasStrings canvasStrings = CanvasStrings.getInstance();
        this.logUtil.putF("Danger Danger Danger: Should Not Be Called Except For Testing Input", this, canvasStrings.PAINT);
        }
    

        public virtual PlayerGameInput getPlayerGameInput()
        {
        return this.playerGameInput;
        }
    

        public virtual void initInputProcessors()
        {
        }
    

        public override void processInput(AllBinaryLayerManager myManager)
        {
        }
    

        public override void paint(Graphics graphics)
        {
        }
    }
}

