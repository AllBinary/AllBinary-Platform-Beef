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

    public class GameDifficultyOptions : CommandForm
    {
        public MIDPUtil meUtil;
        public BasicArrayList list;

        public void jfields_GameDifficultyOptions()
        {
            this.meUtil = MIDPUtil.getInstance();
        }
    

        public this(CommandListener commandListener, String title, BasicArrayList list, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor) : base(commandListener, title, backgrounBasicColor, foregroundBasicColor)
        {
            this.jfields_GameDifficultyOptions();
        
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.list = list;
        this.update();
        this.initCommands(commandListener);
        GameDifficultyFactory gameDifficultyFactory = GameDifficultyFactory.getInstance();
        this.setSelectedId(gameDifficultyFactory.getLevel());
        }
    

        public override void open()
        {
        base.open();
        }
    

        public override void close()
        {
        base.close();
        this.save();
        }
    

        public virtual void save()
        {
        GameDifficultyFactory gameDifficultyFactory = GameDifficultyFactory.getInstance();
        gameDifficultyFactory.setLevel(this.getSelectedId());
        }
    

        public override void initCommands(CommandListener cmdListener)
        {
        GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        this.removeAllCommands();
        this.addCommand(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS);
        this.setCommandListener(cmdListener);
        }
    

        public override void update()
        {
        this.deleteAll();
        this.add(this.list, "Difficulty", Choice.JStatic.EXCLUSIVE);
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
        String METHOD_NAME = "addChoiceGroup";
        String NAME = "Adding Choice: ";
        ChoiceGroup choiceGroup = new ChoiceGroup(name, option, StringUtil.getInstance().getArrayInstance(), NullImage.NULL_IMAGE_ARRAY);
        int32 size = list.size();
        Object anyType = null;
        for (int32 index = 0; index < size; index++)
        {
            anyType = list.objectArray[index];
            this.logUtil.putF(JR.toString(new StringMaker().append_(NAME).append_(JR.toString(anyType))), this, METHOD_NAME);
            choiceGroup.append_(JR.toString(anyType), NullImage.NULL_IMAGE);
        }
        return choiceGroup;
        }
    

        public virtual void setSelectedId(int32 id)
        {
        ChoiceGroup choiceGroup = ((ChoiceGroup)(Object)(this.get(0)));
        choiceGroup.setSelectedIndex(id, true);
        }
    

        public virtual int32 getSelectedId()
        {
        ChoiceGroup choiceGroup = ((ChoiceGroup)(Object)(this.get(0)));
        return choiceGroup.getSelectedIndex();
        }
    

        public virtual int32 getSelectedText()
        {
        ChoiceGroup choiceGroup = ((ChoiceGroup)(Object)(this.get(0)));
        int32 value = JInteger.valueOf(choiceGroup.getString(choiceGroup.getSelectedIndex())).intValue();
        return value;
        }
    }
}

