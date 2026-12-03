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

    public class GameConfigurationTextInput
    {
        public String label;
        public String text;
        public static ABHashtable hashtable;
        public static GameConfigurationTextInput SIMULATOR_IP;
        public static GameConfigurationTextInput SIMULATOR_PORT;

        static this()
        {
            GameConfigurationTextInput.hashtable = StdUtil.getInstance().createHashtable();
            GameConfigurationTextInput.SIMULATOR_IP = new GameConfigurationTextInput("IP: ", "192.168.1.3");
            GameConfigurationTextInput.SIMULATOR_PORT = new GameConfigurationTextInput("Port: ", "8010");
        }

        public void jfields_GameConfigurationTextInput()
        {
            this.label = StringUtil.getInstance().EMPTY_STRING;
            this.text = StringUtil.getInstance().EMPTY_STRING;
        }
    

        public this(String label, String text)
        {
            this.jfields_GameConfigurationTextInput();
        this.setText(text);
        this.setLabel(label);
        GameConfigurationTextInput.hashtable.put(this.getLabel(), this);
        }
    

        public static void update(TextField textField)
        {
        Object anyType = ((Object)(textField.getLabel()));
        GameConfigurationTextInput gameConfigurationTextInput = ((GameConfigurationTextInput)(Object)(GameConfigurationTextInput.hashtable.get(anyType)));
        gameConfigurationTextInput.setText(textField.getString());
        }
    

        public virtual void setText(String text)
        {
        this.text = text;
        }
    

        public virtual String getText()
        {
        return this.text;
        }
    

        public virtual void setLabel(String label)
        {
        this.label = label;
        }
    

        public virtual String getLabel()
        {
        return this.label;
        }
    

        public static ABHashtable getHashtable()
        {
        return GameConfigurationTextInput.hashtable;
        }
    }
}

