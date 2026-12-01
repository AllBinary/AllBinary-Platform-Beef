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

    public class OverlayPaintable : InitUpdatePaintable
    {
        public LogUtil logUtil;

        public void jfields_OverlayPaintable()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_OverlayPaintable();
        }
    

        public override void update()
        {
        {
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.UPDATE, e);
        }
        }
    

        public override void paint(Graphics graphics)
        {
        }
    }
}

