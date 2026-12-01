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

    public class TouchButtonAndroidResources : Init
    {

        public this()
        {
        }
    

        public override void init()
        {
        ResourceUtil resourceUtil = ResourceUtil.getInstance();
        AndroidResources androidResources = AndroidResources.getInstance();
        TouchButtonResource[] RESOURCE_STRING_ARRAY = new TouchButtonResource[] (TouchButtonBlankResource.getInstance(), TouchButtonGenericActionResource.getInstance(), TouchButtonStartResource.getInstance(), TouchButtonUpResource.getInstance(), TouchButtonDownResource.getInstance(), TouchButtonTurnLeftResource.getInstance(), TouchButtonTurnRightResource.getInstance(), TouchButtonStrafeLeftResource.getInstance(), TouchButtonStrafeRightResource.getInstance());
        int32[] RESOURCE_ARRAY = new int32[((int32)RESOURCE_STRING_ARRAY.Count)];
        if (CommonButtons.getInstance().STANDARD_BUTTON_SIZE == 128)
        {
            RESOURCE_ARRAY[0] = AndroidResources.raw.touch_button_128_by_128;
            RESOURCE_ARRAY[1] = AndroidResources.raw.touch_button_generic_action_128_by_128;
            RESOURCE_ARRAY[2] = AndroidResources.raw.touch_button_start_128_by_128;
            RESOURCE_ARRAY[3] = AndroidResources.raw.touch_button_up_arrow_128_by_128;
            RESOURCE_ARRAY[4] = AndroidResources.raw.touch_button_down_arrow_128_by_128;
            RESOURCE_ARRAY[5] = AndroidResources.raw.touch_button_turn_left_arrow_128_by_128;
            RESOURCE_ARRAY[6] = AndroidResources.raw.touch_button_turn_right_arrow_128_by_128;
            RESOURCE_ARRAY[7] = AndroidResources.raw.touch_button_strafe_left_arrow_128_by_128;
            RESOURCE_ARRAY[8] = AndroidResources.raw.touch_button_strafe_right_arrow_128_by_128;
            if (OperatingSystemFactory.getInstance().getOperatingSystemInstance().isOverScan())
            {
                resourceUtil.addResource(RESOURCE_STRING_ARRAY[2].HINT, JInteger.valueOf(AndroidResources.raw.ouya_o));
            }
        }
        else
        {
            RESOURCE_ARRAY[0] = AndroidResources.raw.touch_button_64_by_64;
            RESOURCE_ARRAY[1] = AndroidResources.raw.touch_button_generic_action_64_by_64;
            RESOURCE_ARRAY[2] = AndroidResources.raw.touch_button_start_64_by_64;
            RESOURCE_ARRAY[3] = AndroidResources.raw.touch_button_up_arrow_64_by_64;
            RESOURCE_ARRAY[4] = AndroidResources.raw.touch_button_down_arrow_64_by_64;
            RESOURCE_ARRAY[5] = AndroidResources.raw.touch_button_turn_left_arrow_64_by_64;
            RESOURCE_ARRAY[6] = AndroidResources.raw.touch_button_turn_right_arrow_64_by_64;
            RESOURCE_ARRAY[7] = AndroidResources.raw.touch_button_strafe_left_arrow_64_by_64;
            RESOURCE_ARRAY[8] = AndroidResources.raw.touch_button_strafe_right_arrow_64_by_64;
        }
        for (int32 index = 0; index < ((int32)RESOURCE_ARRAY.Count); index++)
        {
            resourceUtil.addResource(RESOURCE_STRING_ARRAY[index].RESOURCE, JInteger.valueOf(RESOURCE_ARRAY[index]));
        }
        }
    }
}

