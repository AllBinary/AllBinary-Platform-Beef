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

    public class MidletStrings
    {
        public String COMMAND_ACTION;
        public static MidletStrings instance;

        static this()
        {
            MidletStrings.instance = new MidletStrings();
        }

        public this()
        {
            this.jfields_MidletStrings();
        }

        public void jfields_MidletStrings()
        {
            this.COMMAND_ACTION = "commandAction";
        }
    

        public static MidletStrings getInstance()
        {
        return MidletStrings.instance;
        }
    }
}

