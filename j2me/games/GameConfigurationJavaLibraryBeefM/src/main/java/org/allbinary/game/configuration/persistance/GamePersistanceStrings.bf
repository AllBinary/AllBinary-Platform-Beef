// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class GamePersistanceStrings
    {
        public String SAVED_GAME_RECORD_ID;
        public String SAVED_GAME_CONFIGURATION_RECORD_ID;
        public String DEFAULT_INPUT_MAPPING_RECORD_ID;
        public String SAVED_INPUT_CONFIGURATION_RECORD_ID;
        public static GamePersistanceStrings instance;

        static this()
        {
            GamePersistanceStrings.instance = new GamePersistanceStrings();
        }

        public this()
        {
            this.jfields_GamePersistanceStrings();
        }

        public void jfields_GamePersistanceStrings()
        {
            this.SAVED_GAME_RECORD_ID = "_SG";
            this.SAVED_GAME_CONFIGURATION_RECORD_ID = "_SGC";
            this.DEFAULT_INPUT_MAPPING_RECORD_ID = "_DIM";
            this.SAVED_INPUT_CONFIGURATION_RECORD_ID = "_SIC";
        }
    

        public static GamePersistanceStrings getInstance()
        {
        return GamePersistanceStrings.instance;
        }
    }
}

