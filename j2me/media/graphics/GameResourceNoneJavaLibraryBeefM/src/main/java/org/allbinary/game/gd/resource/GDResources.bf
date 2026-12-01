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

    public class GDResources
    {
        public String[] resourceStringArray;
        public int32 currentLayoutRequiredTotal;
        public static GDResources instance;

        static this()
        {
            GDResources.instance = new GDResources();
        }

        public this()
        {
            this.jfields_GDResources();
        }

        public void jfields_GDResources()
        {
            this.resourceStringArray = new String[] ();
        }
    

        public static GDResources getInstance()
        {
        return GDResources.instance;
        }
    }
}

