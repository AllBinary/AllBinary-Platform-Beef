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

    public class LOGGING
    {
        public String name;
        public static BasicArrayList logging;
        public static LOGGING GRAPHICSPAINT;
        public static LOGGING GRAPHICSCREATION;
        public static LOGGING GRAPHICSDELETION;
        public static LOGGING LOADINGERROR;
        public static LOGGING MENUEVENT;
        public static LOGGING MOUSEEVENT;
        public static LOGGING KEYEVENT;
        public static LOGGING ACTIONEVENT;
        public static LOGGING ADJUSTMENTEVENT;
        public static LOGGING COMPONENTEVENT;
        public static LOGGING CONTAINEREVENT;
        public static LOGGING FOCUSEVENT;
        public static LOGGING HIERARCHYEVENT;
        public static LOGGING INPUTEVENT;
        public static LOGGING INVOCATIONEVENT;
        public static LOGGING ITEMEVENT;
        public static LOGGING PAINTEVENT;
        public static LOGGING TEXTEVENT;
        public static LOGGING WINDOWEVENT;

        static this()
        {
            LOGGING.logging = new BasicArrayListD();
            LOGGING.GRAPHICSPAINT = new LOGGING("Graphics Paint");
            LOGGING.GRAPHICSCREATION = new LOGGING("Graphics Creation");
            LOGGING.GRAPHICSDELETION = new LOGGING("Graphics Deletion");
            LOGGING.LOADINGERROR = new LOGGING("Loading Error");
            LOGGING.MENUEVENT = new LOGGING("Menu Action Event");
            LOGGING.MOUSEEVENT = new LOGGING("Mouse Action Event");
            LOGGING.KEYEVENT = new LOGGING("Keyboard Action Event");
            LOGGING.ACTIONEVENT = new LOGGING("Action Event");
            LOGGING.ADJUSTMENTEVENT = new LOGGING("Adjustment Action Event");
            LOGGING.COMPONENTEVENT = new LOGGING("Component Action Event");
            LOGGING.CONTAINEREVENT = new LOGGING("Container Action Event");
            LOGGING.FOCUSEVENT = new LOGGING("Focus Action Event");
            LOGGING.HIERARCHYEVENT = new LOGGING("Hierarchy Action Event");
            LOGGING.INPUTEVENT = new LOGGING("Input Action Event");
            LOGGING.INVOCATIONEVENT = new LOGGING("Invocation Action Event");
            LOGGING.ITEMEVENT = new LOGGING("Item Action Event");
            LOGGING.PAINTEVENT = new LOGGING("Paint Action Event");
            LOGGING.TEXTEVENT = new LOGGING("Text Action Event");
            LOGGING.WINDOWEVENT = new LOGGING("Window Action Event");
        }
    

        public this(String value)
        {
        this.name = value;
        LOGGING.logging.add(value);
        }
    

        public static bool contains(LOGGING logType)
        {
        return LOGGING.logging.contains(JR.toString(logType));
        }
    

        public override String toString()
        {
        return this.name;
        }
    }
}

