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

    public class CommandTextItem : ABTextItem
    {
        public Command command;
    

        public this(Command command, int32 layout, String altText, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor) : base(command.getLabel(), layout, altText, backgroundBasicColor, foregroundBasicColor)
        {
        
        this.command = command;
        }
    

        public override bool isFocusable()
        {
        return true;
        }
    

        public virtual Command getCommand()
        {
        return this.command;
        }
    }
}

