// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class PlayerStateUtil
    {
        public CommonStrings commonStrings;
        public String UNREALIZED;
        public String REALIZED;
        public String PREFETCHED;
        public String STARTED;
        public String CLOSED;
        public static PlayerStateUtil instance;

        static this()
        {
            PlayerStateUtil.instance = new PlayerStateUtil();
        }

        public this()
        {
            this.jfields_PlayerStateUtil();
        }

        public void jfields_PlayerStateUtil()
        {
            this.commonStrings = CommonStrings.getInstance();
            this.UNREALIZED = "UNREALIZED";
            this.REALIZED = "REALIZED";
            this.PREFETCHED = "PREFETCHED";
            this.STARTED = "STARTED";
            this.CLOSED = "CLOSED";
        }
    

        public static PlayerStateUtil getInstance()
        {
        return PlayerStateUtil.instance;
        }
    

        public virtual String convert(int32 state)
        {
        if (state == Player.JStatic.UNREALIZED)
        {
            return this.UNREALIZED;
        }
        else if (state == Player.JStatic.REALIZED)
        {
            return this.REALIZED;
        }
        else if (state == Player.JStatic.PREFETCHED)
        {
            return this.PREFETCHED;
        }
        else if (state == Player.JStatic.STARTED)
        {
            return this.STARTED;
        }
        else if (state == Player.JStatic.CLOSED)
        {
            return this.CLOSED;
        }
        return this.commonStrings.UNKNOWN;
        }
    }
}

