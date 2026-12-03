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

    public class LoadGameForm : CommandForm
    {
        public MIDPUtil meUtil;
        public bool areChoices;

        public void jfields_LoadGameForm()
        {
            this.meUtil = MIDPUtil.getInstance();
        }
    

        public this(CommandListener commandListener, String title, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor) : base(commandListener, title, backgrounBasicColor, foregroundBasicColor)
        {
            this.jfields_LoadGameForm();
        
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.update();
        this.initCommands(commandListener);
        }
    

        public override void initCommands(CommandListener cmdListener)
        {
        GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        this.removeAllCommands();
        this.addCommand(gameCommandsFactory.LOAD_FILE);
        this.addCommand(gameCommandsFactory.DELETE_FILE);
        this.addCommand(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS);
        this.setCommandListener(cmdListener);
        }
    

        public override void update()
        {
        BasicArrayList list = GamePersistanceSingleton.getInstance().getIds();
        this.deleteAll();
        if (list.size() > 0)
        {
            this.add(list, "Select A Saved Game", Choice.JStatic.EXCLUSIVE);
            this.areChoices = true;
        }
        else
        {
            this.meUtil.appendItem(this, new StringItem("No Saved Games", StringUtil.getInstance().EMPTY_STRING, LcduiItem.PLAIN));
            this.areChoices = false;
        }
        base.update();
        }
    

        public void add(BasicArrayList list, String name, int32 option)
        {
        ChoiceGroup choiceGroup = this.getChoiceGroup(list, name, option);
        if (list.size() > 0)
        {
            choiceGroup.setSelectedIndex(0, true);
        }
        this.meUtil.appendItem(this, choiceGroup);
        }
    

        public ChoiceGroup getChoiceGroup(BasicArrayList list, String name, int32 option)
        {
        String METHOD_NAME = "getChoiceGroup";
        String ADDING_CHOICE = "Adding Choice: ";
        ChoiceGroup choiceGroup = new ChoiceGroup(name, option, StringUtil.getInstance().getArrayInstance(), NullImage.NULL_IMAGE_ARRAY);
        int32 size = list.size();
        for (int32 index = 0; index < size; index++)
        {
            Object anyType = list.objectArray[index];
            this.logUtil.putF(JR.toString(new StringMaker().append_(ADDING_CHOICE).append_(JR.toString(anyType))), this, METHOD_NAME);
            choiceGroup.append_(JR.toString(anyType), NullImage.NULL_IMAGE);
        }
        return choiceGroup;
        }
    

        public virtual int32 getSelectedId()
        {
        if (this.areChoices)
        {
            ChoiceGroup choiceGroup = ((ChoiceGroup)(Object)(this.get(0)));
            return choiceGroup.getSelectedIndex();
        }
        else
        {
            return -1;
        }
        }
    

        public virtual int32 getSelectedText()
        {
        if (this.areChoices)
        {
            ChoiceGroup choiceGroup = ((ChoiceGroup)(Object)(this.get(0)));
            int32 value = JInteger.valueOf(choiceGroup.getString(choiceGroup.getSelectedIndex())).intValue();
            return value;
        }
        else
        {
            return -1;
        }
        }
    }
}

