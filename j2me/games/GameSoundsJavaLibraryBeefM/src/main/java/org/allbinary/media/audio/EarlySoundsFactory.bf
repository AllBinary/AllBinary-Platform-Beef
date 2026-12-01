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

    public class EarlySoundsFactory : BaseSoundsFactory
    {
        public static EarlySoundsFactory instance;

        static this()
        {
            EarlySoundsFactory.instance = new EarlySoundsFactory();
        }

        public this()
        {
        }
    

        public override Sound[] getSoundInterfaceArray()
        {
        Sound[] soundInterfaceArray = new Sound[2];
        int32 index = 0;
        soundInterfaceArray[index++] = SelectSound.getInstance();
        soundInterfaceArray[index++] = ErrorSound.getInstance();
        return soundInterfaceArray;
        }
    

        public static EarlySoundsFactory getInstance()
        {
        return EarlySoundsFactory.instance;
        }
    }
}

