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

    public class AbPathData
    {
        public String EXTENSION_SEP;
        public char16 SEPARATORCHAR;
        public String SEPARATOR;
        public static AbPathData instance;

        static this()
        {
            AbPathData.instance = new AbPathData();
        }

        public void jfields_AbPathData()
        {
            this.EXTENSION_SEP = CommonSeps.getInstance().PERIOD;
            this.SEPARATORCHAR = ((char16)'/');
            this.SEPARATOR = CommonSeps.getInstance().FORWARD_SLASH;
        }
    

        public static AbPathData getInstance()
        {
        return AbPathData.instance;
        }
    

        public this()
        {
            this.jfields_AbPathData();
        }
    }
}

