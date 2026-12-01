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

    public class GDLazyResources
    {
        public int32[] imageResourceWidthArray;
        public int32[] imageResourceHeightArray;
        public String[] requiredResourcesBeforeLoadingArray;
        public static GDLazyResources instance;

        static this()
        {
            GDLazyResources.instance = new GDLazyResources();
        }

        public this()
        {
            this.jfields_GDLazyResources();
        }

        public void jfields_GDLazyResources()
        {
            this.imageResourceWidthArray = new int32[] ();
            this.imageResourceHeightArray = new int32[] ();
            this.requiredResourcesBeforeLoadingArray = new String[] ();
        }
    

        public static GDLazyResources getInstance()
        {
        return GDLazyResources.instance;
        }
    }
}

