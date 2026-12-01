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

    public class GenericConfigData
    {
        public static String RELATIVE_PATH;
        public static String CONFIG_PATH;
        public static String MODULE_RELATIVE_PATH;
        public static String GAME_MODULE_RELATIVE_PATH;
        public static String MMO_GAME_MODULE_RELATIVE_PATH;
        public static String FREE_MMO_GAME_MODULE_RELATIVE_PATH;

        static this()
        {
            GenericConfigData.RELATIVE_PATH = "./";
            GenericConfigData.CONFIG_PATH = "modules/configs/";
            GenericConfigData.MODULE_RELATIVE_PATH = JR.cat(JR.cat(JR.str(GenericConfigData.RELATIVE_PATH), JR.str(GenericConfigData.CONFIG_PATH)), "allbinary/input/automation/module/");
            GenericConfigData.GAME_MODULE_RELATIVE_PATH = JR.cat(JR.str(GenericConfigData.MODULE_RELATIVE_PATH), "game/");
            GenericConfigData.MMO_GAME_MODULE_RELATIVE_PATH = JR.cat(JR.str(GenericConfigData.GAME_MODULE_RELATIVE_PATH), "mmog/");
            GenericConfigData.FREE_MMO_GAME_MODULE_RELATIVE_PATH = "free/";
        }
    

        public this()
        {
        }
    }
}

