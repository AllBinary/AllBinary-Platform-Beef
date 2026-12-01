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

    public class ViewCustomizersTag : StoreValidationTransformTag
    {
    

        public this()
        {
        }
    

        public override int32 doStartTag()
        {
        {
            this.setName("Add Validation Customizers View");
            this.setObjectFile("views.admin.customizers.CustomizersValidationView");
            return base.doStartTag();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return ViewCustomizersTag.SKIP_BODY;
        }
        }
    }
}

