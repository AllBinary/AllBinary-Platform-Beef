// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2002 AllBinary 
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

    public class LayerCaptionResources
    {
        public String RESOURCE;
        public static LayerCaptionResources instance;

        static this()
        {
            LayerCaptionResources.instance = new LayerCaptionResources();
        }

        public void jfields_LayerCaptionResources()
        {
            this.RESOURCE = "/unit_message_bubbled_box.png";
        }
    

        public static LayerCaptionResources getInstance()
        {
        return LayerCaptionResources.instance;
        }
    

        public this()
        {
            this.jfields_LayerCaptionResources();
        }
    }
}

