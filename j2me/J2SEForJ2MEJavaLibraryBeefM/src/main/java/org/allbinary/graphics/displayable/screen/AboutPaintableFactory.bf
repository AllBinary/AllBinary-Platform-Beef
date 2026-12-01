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

    public class AboutPaintableFactory
    {
        public Paintable[] paintableArray;
        public static AboutPaintableFactory instance;

        static this()
        {
            AboutPaintableFactory.instance = new AboutPaintableFactory();
        }

        public void jfields_AboutPaintableFactory()
        {
            this.paintableArray = new Paintable[] (NullPaintable.getInstance());
        }
    

        public static AboutPaintableFactory getInstance()
        {
        return AboutPaintableFactory.instance;
        }
    

        public this()
        {
            this.jfields_AboutPaintableFactory();
        String[] INFO = new String[] ("Built with the", "AllBinary Platform", StringUtil.getInstance().EMPTY_STRING, "Comments or Questions:", "support@allbinary.com");
        String[] DEVELOPERS = new String[] ("Developed By:", "Travis Berthelot");
        this.paintableArray = AboutPaintable.getInstance(INFO, DEVELOPERS).getPaintableArrayInstance();
        }
    }
}

