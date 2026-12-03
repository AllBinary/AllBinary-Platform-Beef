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

    public class DemoCanvasBasicStartInputProcessor : BasicMenuInputProcessor
    {
    

        public this(BasicArrayList gameKeyEventList, RunnableCanvas gameCanvas) : base(gameKeyEventList, -1, gameCanvas)
        {
        
        }
    

        public override int32 processInputList()
        {
        BasicArrayList list = this.getGameKeyEventList();
        int32 size = list.size();
        GameKeyEvent gameKeyEvent = null;
        for (int32 index = 0; index < size; index++)
        {
            gameKeyEvent = ((GameKeyEvent)(Object)(list.objectArray[index]));
            this.logUtil.putF(JR.toString(new StringMaker().append_("Start GameKey: ").append_(StringUtil.getInstance().toString(gameKeyEvent))), this, GameInputStrings.getInstance().PROCESS_INPUT);
        }
        this.getCanvas().getCustomCommandListener().commandAction(GameCommandsFactory.getInstance().START_COMMAND, NullCanvas.NULL_CANVAS);
        return size;
        }
    }
}

