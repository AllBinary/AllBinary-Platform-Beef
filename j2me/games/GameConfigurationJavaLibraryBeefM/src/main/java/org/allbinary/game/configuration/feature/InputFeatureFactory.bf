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

    public class InputFeatureFactory
    {
        public InputFeature REMOVE_DUPLICATE_KEY_PRESSES;
        public InputFeature INPUT_MAPPING;
        public InputFeature MULTI_KEY_PRESS;
        public InputFeature SINGLE_KEY_REPEAT_PRESS;
        public InputFeature SINGLE_KEY_PRESS;
        public static InputFeatureFactory instance;

        static this()
        {
            InputFeatureFactory.instance = new InputFeatureFactory();
        }

        public void jfields_InputFeatureFactory()
        {
            this.REMOVE_DUPLICATE_KEY_PRESSES = new InputFeature("Remove Duplicate Key Presses");
            this.INPUT_MAPPING = new InputFeature("Input Mapping");
            this.MULTI_KEY_PRESS = new InputFeature("Multi Key Press");
            this.SINGLE_KEY_REPEAT_PRESS = new InputFeature("Single Key Repeat Press");
            this.SINGLE_KEY_PRESS = new InputFeature("Single Key Press");
        }
    

        public static InputFeatureFactory getInstance()
        {
        return InputFeatureFactory.instance;
        }
    

        public this()
        {
            this.jfields_InputFeatureFactory();
        }
    

        public virtual bool isSingleKeyProcessing()
        {
        Features features = Features.getInstance();
        if (features.isFeature(this.SINGLE_KEY_REPEAT_PRESS) || features.isFeature(this.SINGLE_KEY_PRESS))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    }
}

