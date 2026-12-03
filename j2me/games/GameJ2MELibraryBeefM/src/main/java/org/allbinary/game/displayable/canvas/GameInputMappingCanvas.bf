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

    public class GameInputMappingCanvas : GameCommandCanvas, InputMappingInterface
    {
        public ProcessPaintable paintable;
        public InputMappingHelpPaintable helpPaintable;
        public ColorFillBasePaintable colorFillPaintable;
        public PersistentInputMapping inputMapping;
        public GameKey NONE;
        public AbeClientInformationInterface abeClientInformation;
        public GameKey selectedGameKey;
        public Input selectedInput;
        public InputFactory inputFactory;
        public const String NAME = "GameInputMappingCanvas";
        public static Command DISPLAY;
        public static Command DEFAULT;

        static this()
        {
            GameInputMappingCanvas.DISPLAY = new Command("Controls", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 2);
            GameInputMappingCanvas.DEFAULT = new Command("Default", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 2);
        }

        public void jfields_GameInputMappingCanvas()
        {
            this.NONE = GameKeyFactory.getInstance().NONE;
            this.selectedGameKey = this.NONE;
            this.selectedInput = this.NONE;
            this.inputFactory = InputFactory.getInstance();
        }
    

        public this(AbeClientInformationInterface abeClientInformation, CommandListener commandListener, AllBinaryGameLayerManager allBinaryGameLayerManager, HelpPaintable helpPaintable) : base(commandListener, GameInputMappingCanvas.NAME, allBinaryGameLayerManager.getBackgroundBasicColor(), allBinaryGameLayerManager.getForegroundBasicColor())
        {
            this.jfields_GameInputMappingCanvas();
        
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        if (helpPaintable == null)
        {
            { JR.Throw(new JException("Help Paintable Exception")); return; }
        }
        this.abeClientInformation = abeClientInformation;
        this.helpPaintable = ((InputMappingHelpPaintable)(Object)(helpPaintable));
        this.inputMapping = PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance();
        this.paintable = new ProcessPaintable();
        this.colorFillPaintable = ColorFillPaintableFactory.getInstance().getInstance(allBinaryGameLayerManager.getBackgroundBasicColor(), false);
        }
    

        public override void close()
        {
        base.close();
        this.paintable.process();
        this.selectedGameKey = this.NONE;
        this.selectedInput = this.NONE;
        this.update();
        }
    

        public override void initCommands(CommandListener cmdListener)
        {
        this.removeAllCommands();
        this.addCommand(GameCommandsFactory.getInstance().CLOSE_AND_SHOW_GAME_CANVAS);
        this.addCommand(GameInputMappingCanvas.DEFAULT);
        this.addCommand(GameInputMappingInstructionsCanvas.DISPLAY);
        this.setCommandListener(cmdListener);
        }
    

        public override void keyPressed(int32 keyCode)
        {
        this.keyPressedByDevice(keyCode, 0);
        }
    

        public override void keyReleased(int32 keyCode)
        {
        this.keyReleasedByDevice(keyCode, 0);
        }
    

        public override void keyRepeated(int32 keyCode)
        {
        this.keyRepeatedByDevice(keyCode, 0);
        }
    

        public override void keyPressedByDevice(int32 keyCode, int32 deviceId)
        {
        this.addGameKey(keyCode, false);
        base.keyPressedByDevice(keyCode, 0);
        }
    

        public void addGameKey(int32 keyCode, bool repeated)
        {
        {
            this.logUtil.putF(JR.toString(new StringMaker().append_("Raw Device Key Code: ").append_(JInteger.toHexString(keyCode))), this, this.gameInputStrings.ADD_KEY_EVENT);
            GameKey gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this, keyCode);
            Input input = this.inputFactory.getInstanceById(keyCode);
            this.processInputMapping(gameKey, input);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put("Key Event Error", this, this.gameInputStrings.ADD_KEY_EVENT, e);
        }
        }
    

        public virtual void processInputMapping(GameKey gameKey, Input input)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("Start Passed GameKey: ");
        stringBuffer.append_(this.stringUtil.toString(gameKey));
        stringBuffer.append_(" Input: ");
        stringBuffer.append_(this.stringUtil.toString(input));
        this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.PROCESS);
        if (!JR.same(this.selectedGameKey, this.NONE))
        {
            this.gameActionCrud(gameKey, input);
        }
        else
        {
            this.setSelectedAction(gameKey);
        }
        }
    

        public void setSelectedAction(GameKey gameKey)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_("Selected GameKey: ").append_(this.stringUtil.toString(gameKey))), this, "setSelectedAction");
        this.selectedGameKey = gameKey;
        this.selectedInput = this.NONE;
        this.helpPaintable.update(this.selectedGameKey, this.selectedInput);
        this.repaintBehavior.onChangeRepaint(this);
        }
    

        public void gameActionCrud(GameKey gameKey, Input input)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("Start GameKey: ");
        stringBuffer.append_(this.stringUtil.toString(this.selectedGameKey));
        stringBuffer.append_(" Input: ");
        stringBuffer.append_(this.stringUtil.toString(this.selectedInput));
        this.logUtil.putF(JR.toString(stringBuffer), this, "gameActionCrud");
        if (JR.same(this.selectedInput, this.NONE))
        {
            BasicArrayList list = this.inputMapping.getInputMapping().getMappedInput(this.selectedGameKey);
            bool isInputAlreadyMappedToSelectedAction = list.contains(input);
            if (isInputAlreadyMappedToSelectedAction)
            {
                this.logUtil.putF(JR.toString(new StringMaker().append_("Already Mapped Input: ").append_(this.stringUtil.toString(input))), this, "gameActionCrud");
                this.selectedInput = input;
                this.helpPaintable.update(this.selectedGameKey, this.selectedInput);
                this.repaintBehavior.onChangeRepaint(this);
            }
            else
            {
                this.addNewMapping(gameKey, input);
            }
        }
        else if (this.inputMapping.isDelete(input))
        {
            this.deleteCurrentMapping();
        }
        else
        {
            this.setSelectedAction(gameKey);
        }
        }
    

        public void addNewMapping(GameKey gameKey, Input input)
        {
        String METHOD_NAME = "addNewMapping";
        this.logUtil.putF(this.commonStrings.START, this, METHOD_NAME);
        bool isInputAlreadyMapped = this.inputMapping.getInputMapping().isMapped(input);
        if ((!(isInputAlreadyMapped)) && (!(this.inputMapping.isSystemInput(input))))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Add Key Mapping : GameKey: ");
            stringBuffer.append_(this.stringUtil.toString(this.selectedGameKey));
            stringBuffer.append_(" Input: ");
            stringBuffer.append_(this.stringUtil.toString(this.selectedInput));
            this.logUtil.putF(JR.toString(stringBuffer), this, METHOD_NAME);
            this.inputMapping.getInputMapping().add(this.selectedGameKey, input);
            this.selectedInput = input;
            this.update();
        }
        else
        {
            this.logUtil.putF("Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to", this, METHOD_NAME);
            this.setSelectedAction(gameKey);
        }
        }
    

        public void deleteCurrentMapping()
        {
        String METHOD_NAME = "deleteCurrentMapping";
        BasicArrayList list = this.inputMapping.getInputMapping().getMappedInput(this.selectedGameKey);
        if (list.size() > 1)
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Start GameKey: ");
            stringBuffer.append_("Remove Key Mapping: GameKey: ");
            stringBuffer.append_(this.stringUtil.toString(this.selectedGameKey));
            stringBuffer.append_(" Input: ");
            stringBuffer.append_(this.stringUtil.toString(this.selectedInput));
            this.logUtil.putF(JR.toString(stringBuffer), this, METHOD_NAME);
            this.inputMapping.getInputMapping().remove(this.selectedGameKey, this.selectedInput);
            this.selectedInput = this.NONE;
            this.update();
        }
        else
        {
            this.logUtil.putF("Can't Remove Last Key Mapping", this, METHOD_NAME);
        }
        }
    

        public virtual void setDefault()
        {
        this.inputMapping.setDefault(this.abeClientInformation);
        this.helpPaintable.update(this.NONE, this.NONE);
        this.repaintBehavior.onChangeRepaint(this);
        }
    

        public override void update()
        {
        this.inputMapping.update(this.abeClientInformation);
        this.helpPaintable.update(this.selectedGameKey, this.selectedInput);
        this.repaintBehavior.onChangeRepaint(this);
        }
    

        public override void paint(Graphics graphics)
        {
        this.colorFillPaintable.paint(graphics);
        this.helpPaintable.paint(graphics);
        this.paintable.paint(graphics);
        base.paint(graphics);
        }
    }
}

