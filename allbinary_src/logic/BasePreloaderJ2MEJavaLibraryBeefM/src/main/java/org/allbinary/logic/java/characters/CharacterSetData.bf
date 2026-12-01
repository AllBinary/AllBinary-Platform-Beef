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

    public class CharacterSetData
    {
        public String US_ASCII;
        public String ISO_8859_1;
        public String UTF_8;
        public String UTF_16;
        public String UTF_16BE;
        public String UTF_16LE;
        public static CharacterSetData instance;

        static this()
        {
            CharacterSetData.instance = new CharacterSetData();
        }

        public void jfields_CharacterSetData()
        {
            this.US_ASCII = "US-ASCII";
            this.ISO_8859_1 = "ISO-8859-1";
            this.UTF_8 = "UTF-8";
            this.UTF_16 = "UTF-16";
            this.UTF_16BE = "UTF-16BE";
            this.UTF_16LE = "UTF-16LE";
        }
    

        public static CharacterSetData getInstance()
        {
        return CharacterSetData.instance;
        }
    

        public this()
        {
            this.jfields_CharacterSetData();
        }
    }
}

