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

    public class NoPlayer : BasicPlayer
    {
        public static NoPlayer NO_PLAYER;

        static this()
        {
            NoPlayer.NO_PLAYER = new NoPlayer();
        }
    

        public this()
        {
        }
    

        public override void close()
        {
        }
    

        public override String getContentType()
        {
        return StringUtil.getInstance().NULL_STRING;
        }
    

        public override Control getControl(String controlType)
        {
        return new NullControl();
        }
    

        public override Control[] getControls()
        {
        return new Control[0];
        }
    }
}

