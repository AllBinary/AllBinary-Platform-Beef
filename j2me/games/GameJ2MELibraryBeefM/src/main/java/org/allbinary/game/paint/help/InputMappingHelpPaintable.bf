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

    public class InputMappingHelpPaintable : HelpPaintable
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public CommonSeps commonSeps;
        public StringUtil stringUtil;
        public BasicColorFactory basicColorFactory;
        public GameKey NONE;
        public String EMPTY_STRING;
        public GameInputMapping[] gameInputMappingArray;
        public BasicArrayList[] keyMappingArray;
        public BasicColor[] actionBasicColor;
        public BasicColor[][] inputBasicColorArray;
        public BasicColor selectedBasicColor;
        public UpdateMyFontProperties updateMyFontProperties;
        public const String AND = " and ";
        public const String SEP = ", ";
        public const String MORE_THAN_TWO_IN_LIST_AND = ", and ";

        public void jfields_InputMappingHelpPaintable()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.commonSeps = CommonSeps.getInstance();
            this.stringUtil = StringUtil.getInstance();
            this.basicColorFactory = BasicColorFactory.getInstance();
            this.NONE = GameKeyFactory.getInstance().NONE;
            this.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
            this.keyMappingArray = new BasicArrayList[0];
            this.actionBasicColor = BasicColorUtil.getInstance().ZERO_ARRAY;
            this.inputBasicColorArray = JR.newArray2<BasicColor>(0, 0);
            this.updateMyFontProperties = new UpdateMyFontProperties();
        }
    

        public this(GameInputMapping[] gameInputMappingArray, BasicColor backgroundBasicColor, BasicColor basicColor) : base("Input Mapping", backgroundBasicColor, basicColor)
        {
            this.jfields_InputMappingHelpPaintable();
        
        this.gameInputMappingArray = gameInputMappingArray;
        this.update(this.NONE, this.NONE);
        if ((JR.same(backgroundBasicColor, this.basicColorFactory.WHITE)) || (JR.same(basicColor, this.basicColorFactory.WHITE)))
        {
            this.selectedBasicColor = this.basicColorFactory.RED;
        }
        else
        {
            this.selectedBasicColor = this.basicColorFactory.WHITE;
        }
        }
    

        public override void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        UpdateMyFontProperties updateMyFontProperties = new UpdateMyFontProperties();
        updateMyFontProperties.charHeight = font.getHeight();
        StringMaker stringMaker = new StringMaker();
        String[] inputInfo = this.inputInfo;
        int32 size = ((int32)inputInfo.Count);
        updateMyFontProperties.actionStringArray = new String[size];
        updateMyFontProperties.keymappingBeginWidthArray = new int32[size];
        updateMyFontProperties.actionStringDeltaXArray = new int32[size];
        updateMyFontProperties.inputDeltaXArray = JR.newArray2<int32>(size, 0);
        updateMyFontProperties.sepArray = JR.newArray2<String>(size, 0);
        updateMyFontProperties.sepWidthArray = JR.newArray2<int32>(size, 0);
        BasicArrayList list = null;
        String keyMappings = null;
        String actionString = null;
        Input input = null;
        int32 size2 = 0;
        for (int32 index = 0; index < size; index++)
        {
            list = this.keyMappingArray[index];
            keyMappings = this.get(list);
            stringMaker.delete_(0, stringMaker.length());
            actionString = JR.toString(stringMaker.append_(inputInfo[index]).append_(this.commonSeps.COLON).append_(this.commonSeps.SPACE).append_(this.commonSeps.SPACE));
            updateMyFontProperties.actionStringArray[index] = actionString;
            stringMaker.delete_(0, stringMaker.length());
            updateMyFontProperties.keymappingBeginWidthArray[index] = (font.stringWidth(JR.toString(stringMaker.append_(updateMyFontProperties.actionStringArray[index]).append_(keyMappings))) >> 1);
            updateMyFontProperties.actionStringDeltaXArray[index] = font.stringWidth(actionString);
            size2 = list.size();
            updateMyFontProperties.inputDeltaXArray[index] = new int32[size2];
            updateMyFontProperties.sepArray[index] = new String[size2];
            updateMyFontProperties.sepWidthArray[index] = new int32[size2];
            for (int32 index2 = 0; index2 < size2; index2++)
            {
                input = ((Input)(Object)(list.objectArray[index2]));
                updateMyFontProperties.inputDeltaXArray[index][index2] = font.stringWidth(input.getName());
                updateMyFontProperties.sepArray[index][index2] = this.EMPTY_STRING;
                if ((index2 + 1) < list.size())
                {
                    if (list.size() == 2)
                    {
                        updateMyFontProperties.sepArray[index][index2] = InputMappingHelpPaintable.AND;
                    }
                    else
                    {
                        if ((index2 + 2) == list.size())
                        {
                            updateMyFontProperties.sepArray[index][index2] = InputMappingHelpPaintable.MORE_THAN_TWO_IN_LIST_AND;
                        }
                        else
                        {
                            updateMyFontProperties.sepArray[index][index2] = InputMappingHelpPaintable.SEP;
                        }
                    }
                }
                if (!JR.same(updateMyFontProperties.sepArray[index][index2], this.EMPTY_STRING))
                {
                    updateMyFontProperties.sepWidthArray[index][index2] = font.stringWidth(updateMyFontProperties.sepArray[index][index2]);
                }
            }
        }
        this.updateMyFontProperties = updateMyFontProperties;
        base.updateMeasurement(graphics);
        }
    

        public virtual void update(GameKey selectedGameKey, Input selectedInput)
        {
        StringMaker stringMaker = new StringMaker();
        this.logUtil.putF(JR.toString(stringMaker.append_(CommonLabels.getInstance().START_LABEL).append_("selected GameKey: ").append_(this.stringUtil.toString(selectedGameKey)).append_(" Input: ").append_(this.stringUtil.toString(selectedInput))), this, this.commonStrings.UPDATE);
        PersistentInputMapping gameKeyMapping = PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance();
        int32 size = ((int32)this.gameInputMappingArray.Count);
        String[] keyInfo = new String[size];
        BasicArrayList[] keyMappingArray = new BasicArrayList[size];
        BasicColor[] actionBasicColor = new BasicColor[size];
        BasicColor[][] inputBasicColorArray = new BasicColor[size][];
        GameInputMapping gameInputMapping = null;
        GameKey gameKey = null;
        BasicArrayList list = null;
        for (int32 index = 0; index < size; index++)
        {
            gameInputMapping = this.gameInputMappingArray[index];
            gameKey = gameInputMapping.getGameKey();
            list = gameKeyMapping.getInputMapping().getMappedInput(gameKey);
            int32 size2 = list.size();
            inputBasicColorArray[index] = new BasicColor[size2];
            for (int32 index2 = 0; index2 < size2; index2++)
            {
                inputBasicColorArray[index][index2] = this.basicColor;
            }
            if (JR.same(gameKey, selectedGameKey))
            {
                stringMaker.delete_(0, stringMaker.length());
                this.logUtil.putF(JR.toString(stringMaker.append_("Found: selected GameKey: ").append_(this.stringUtil.toString(selectedGameKey))), this, this.commonStrings.UPDATE);
                actionBasicColor[index] = this.selectedBasicColor;
                int32 indexOfSelectedInput = list.indexOf(selectedInput);
                if (indexOfSelectedInput >= 0)
                {
                    stringMaker.delete_(0, stringMaker.length());
                    this.logUtil.putF(JR.toString(stringMaker.append_("Found: selected Input: ").append_(this.stringUtil.toString(selectedInput))), this, this.commonStrings.UPDATE);
                    inputBasicColorArray[index][indexOfSelectedInput] = this.selectedBasicColor;
                }
            }
            else
            {
                actionBasicColor[index] = this.basicColor;
            }
            keyInfo[index] = gameInputMapping.getName();
            keyMappingArray[index] = list;
        }
        this.keyMappingArray = keyMappingArray;
        this.actionBasicColor = actionBasicColor;
        this.inputBasicColorArray = inputBasicColorArray;
        base.setInputInfoP(keyInfo);
        this.myFontProcessor = this.updateMyFontProcessor;
        }
    

        public String get(BasicArrayList keyList)
        {
        StringMaker stringBuffer = new StringMaker();
        Input key = null;
        int32 size = keyList.size();
        for (int32 index = 0; index < size; index++)
        {
            key = ((Input)(Object)(keyList.objectArray[index]));
            stringBuffer.append_(key.getName());
            if ((index + 1) < keyList.size())
            {
                if (keyList.size() == 2)
                {
                    stringBuffer.append_(InputMappingHelpPaintable.AND);
                }
                else
                {
                    if ((index + 2) == keyList.size())
                    {
                        stringBuffer.append_(InputMappingHelpPaintable.MORE_THAN_TWO_IN_LIST_AND);
                    }
                    else
                    {
                        stringBuffer.append_(InputMappingHelpPaintable.SEP);
                    }
                }
            }
        }
        return JR.toString(stringBuffer);
        }
    

        public override void paint(Graphics graphics)
        {
        this.myFontProcessor.process(graphics);
        int32 halfWidth = this.displayInfo.getLastHalfWidth();
        graphics.setColor(this.basicColor.intValue());
        graphics.drawString(this.title, halfWidth - this.titleBeginWidth, this.updateMyFontProperties.charHeight, this.anchor);
        String[] inputInfo = this.inputInfo;
        int32 size = ((int32)inputInfo.Count);
        int32 y = 0;
        int32 deltaX = 0;
        int32 size2 = 0;
        String actionString = null;
        Input input = null;
        BasicArrayList list = null;
        String sep = null;
        int32 beginWidth = 0;
        for (int32 index = 0; index < size; index++)
        {
            y = (index + 3) * this.updateMyFontProperties.charHeight;
            deltaX = 0;
            list = this.keyMappingArray[index];
            size2 = list.size();
            beginWidth = this.updateMyFontProperties.keymappingBeginWidthArray[index];
            graphics.setColor(this.actionBasicColor[index].intValue());
            actionString = this.updateMyFontProperties.actionStringArray[index];
            graphics.drawString(actionString, (halfWidth - beginWidth) + deltaX, y, this.anchor);
            deltaX += this.updateMyFontProperties.actionStringDeltaXArray[index];
            for (int32 index2 = 0; index2 < size2; index2++)
            {
                input = ((Input)(Object)(list.objectArray[index2]));
                graphics.setColor(this.inputBasicColorArray[index][index2].intValue());
                graphics.drawString(input.getName(), (halfWidth - beginWidth) + deltaX, y, this.anchor);
                deltaX += this.updateMyFontProperties.inputDeltaXArray[index][index2];
                sep = this.updateMyFontProperties.sepArray[index][index2];
                graphics.setColor(this.basicColor.intValue());
                graphics.drawString(sep, (halfWidth - beginWidth) + deltaX, y, this.anchor);
                deltaX += this.updateMyFontProperties.sepWidthArray[index][index2];
            }
        }
        }
    }
}

