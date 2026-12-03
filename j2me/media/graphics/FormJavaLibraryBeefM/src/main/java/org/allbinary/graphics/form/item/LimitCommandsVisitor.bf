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

    public class LimitCommandsVisitor : Visitor
    {
        public bool isNotSmallDisplay;
    

        public this()
        {
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        this.isNotSmallDisplay = (displayInfo.isPortrait() && (displayInfo.getLastHeight() > ScreenInfo.getInstance().SMALL_WIDTH)) || ((!(displayInfo.isPortrait())) && (displayInfo.getLastHeight() > ScreenInfo.getInstance().SMALL_HEIGHT));
        }
    

        public override Object visit(Object anyType)
        {
        Command command = ((Command)(Object)(anyType));
        BooleanFactory booleanFactory = BooleanFactory.getInstance();
        if (((this.isNotSmallDisplay || (command.getPriority() == 1)) || (JR.same(command, GameCommandsFactory.getInstance().EXIT_COMMAND))) || (JR.same(command, GameCommandsFactory.getInstance().EXIT_WITHOUT_PROGRESS_COMMAND)))
        {
            return booleanFactory.TRUE;
        }
        else
        {
            return booleanFactory.FALSE;
        }
        }
    }
}

