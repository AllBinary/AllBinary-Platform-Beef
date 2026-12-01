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

    public class ABToGBUtil
    {
        public Canvas abCanvas;
        public AllBinaryGameLayerManager allBinaryGameLayerManager;
        public static ABToGBUtil instance;

        static this()
        {
            ABToGBUtil.instance = new ABToGBUtil();
        }

        public this()
        {
            this.jfields_ABToGBUtil();
        }

        public void jfields_ABToGBUtil()
        {
            this.abCanvas = NullCanvas.NULL_CANVAS;
            this.allBinaryGameLayerManager = AllBinaryGameLayerManager.getNullInstance();
        }
    

        public static ABToGBUtil getInstance()
        {
        return ABToGBUtil.instance;
        }
    }
}

