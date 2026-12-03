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

    public class CommandTextItemArrayFactory
    {
        public BasicArrayList list;
        public Visitor visitorInterface;

        public void jfields_CommandTextItemArrayFactory()
        {
            this.list = new BasicArrayListD();
        }
    

        public this(Visitor visitorInterface)
        {
            this.jfields_CommandTextItemArrayFactory();
        this.visitorInterface = visitorInterface;
        }
    

        public ABCustomItem[] getInstance(Object vector, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
        {
        VectorUtil vectorUtil = VectorUtil.getInstance();
        int32 size = vectorUtil.getSize(vector);
        this.list.clear();
        CommandTextItem textItem = null;
        int32 priorityLimit = 7;
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        bool isLargeEnoughDisplayForBigMenu = (displayInfo.isPortrait() && (displayInfo.getLastHeight() >= ScreenInfo.getInstance().MEDIUM_WIDTH)) || ((!(displayInfo.isPortrait())) && (displayInfo.getLastWidth() >= ScreenInfo.getInstance().MEDIUM_WIDTH));
        if ((!(isLargeEnoughDisplayForBigMenu)) && (size > 3))
        {
            priorityLimit = 3;
        }
        Command command = null;
        for (int32 index = 0; index < size; index++)
        {
            command = ((Command)(Object)(vectorUtil.elementAt(vector, index)));
            if (command.getPriority() < priorityLimit)
            {
                Object aBoolean = ((Object)(this.visitorInterface.visit(command)));
                if (JR.booleanValue(aBoolean))
                {
                    textItem = new CommandTextItem(command, LcduiImageItem.LAYOUT_DEFAULT, StringUtil.getInstance().EMPTY_STRING, backgroundBasicColor, foregroundBasicColor);
                    this.list.add(textItem);
                }
            }
        }
        ABCustomItem[] textItemArray = new ABCustomItem[this.list.size()];
        int32 size2 = ((int32)textItemArray.Count);
        for (int32 index = 0; index < size2; index++)
        {
            textItemArray[index] = ((ABCustomItem)(Object)(this.list.objectArray[index]));
        }
        return textItemArray;
        }
    }
}

