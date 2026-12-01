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

    public class PersistanceStrings
    {
        public String SAVING;
        public String NUMBER_OF_RECORDS;
        public String LOADING_ID;
        public String LOAD_ALL;
        public String DELETING_WITH_ID;
        public String CLOSING_RECORDSTORE;
        public String NOT_SAVING;
        public String ERROR_LOADING;
        public String ERROR_LOADING_ID;
        public String ID;
        public String GAME_ACTION_INPUT;
        public static PersistanceStrings instance;

        static this()
        {
            PersistanceStrings.instance = new PersistanceStrings();
        }

        public this()
        {
            this.jfields_PersistanceStrings();
        }

        public void jfields_PersistanceStrings()
        {
            this.SAVING = "Saving: ";
            this.NUMBER_OF_RECORDS = "Number of records: ";
            this.LOADING_ID = "Loading data with id: ";
            this.LOAD_ALL = "loadAll";
            this.DELETING_WITH_ID = "Deleting data with id: ";
            this.CLOSING_RECORDSTORE = "Closing RecordStore";
            this.NOT_SAVING = "Not Saving: ";
            this.ERROR_LOADING = "Error Loading gameActionInput: ";
            this.ERROR_LOADING_ID = "Error Loading id: ";
            this.ID = " id: ";
            this.GAME_ACTION_INPUT = " GameActionInput: ";
        }
    

        public static PersistanceStrings getInstance()
        {
        return PersistanceStrings.instance;
        }
    }
}

