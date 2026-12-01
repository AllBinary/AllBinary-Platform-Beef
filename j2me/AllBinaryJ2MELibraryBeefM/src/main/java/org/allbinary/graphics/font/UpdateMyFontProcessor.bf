// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class UpdateMyFontProcessor : MyFontProcessor
    {
        public UpdateMyFontInterface updateMeasurementProcessor;
    

        public this(UpdateMyFontInterface keyValueDrawCharArray)
        {
        this.updateMeasurementProcessor = keyValueDrawCharArray;
        }
    

        public override void process(Graphics graphics)
        {
        this.updateMeasurementProcessor.updateMeasurement(graphics);
        }
    }
}

