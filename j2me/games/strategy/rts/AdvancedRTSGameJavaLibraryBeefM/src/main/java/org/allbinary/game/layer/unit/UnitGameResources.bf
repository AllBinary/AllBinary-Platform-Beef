// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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

    public class UnitGameResources : BasicGameResources
    {
        public String NAME;
        public String RESOURCE_ICON_ANIMATION;
        public String RESOURCE_ICON_BUILD;
        public String RESOURCE_ICON;
        public String ICON_SIZE;
        public const String ICON = "_icon";
        public const String BUILD = "_build";
        public const String DESTROY = "_destroy";
        public static String ICON_BUILD;

        static this()
        {
            UnitGameResources.ICON_BUILD = JR.cat("_icon", JR.str(UnitGameResources.BUILD));
        }

        public void jfields_UnitGameResources()
        {
            this.NAME = StringUtil.getInstance().EMPTY_STRING;
            this.RESOURCE_ICON_ANIMATION = StringUtil.getInstance().EMPTY_STRING;
            this.RESOURCE_ICON_BUILD = StringUtil.getInstance().EMPTY_STRING;
            this.RESOURCE_ICON = StringUtil.getInstance().EMPTY_STRING;
            this.ICON_SIZE = "_64_by_64.png";
        }
    

        public this()
        {
            this.jfields_UnitGameResources();
        }
    

        public override void append_(String ROOT, String sizeString)
        {
        base.append_(ROOT, sizeString);
        String string_ = GameGraphicsResourceUtil.getInstance().getName();
        BasicGameResources.stringBuffer.delete_(0, BasicGameResources.stringBuffer.length());
        BasicGameResources.stringBuffer.append_(ROOT);
        BasicGameResources.stringBuffer.append_(UnitGameResources.DESTROY);
        BasicGameResources.stringBuffer.append_(string_);
        BasicGameResources.stringBuffer.append_(sizeString);
        this.RESOURCE_DESTROY = JR.toString(BasicGameResources.stringBuffer);
        BasicGameResources.stringBuffer.delete_(0, BasicGameResources.stringBuffer.length());
        BasicGameResources.stringBuffer.append_(UnitGameResources.ICON);
        BasicGameResources.stringBuffer.append_(ROOT);
        this.RESOURCE_ICON_ANIMATION = JR.toString(BasicGameResources.stringBuffer);
        BasicGameResources.stringBuffer.delete_(0, BasicGameResources.stringBuffer.length());
        BasicGameResources.stringBuffer.append_(ROOT);
        BasicGameResources.stringBuffer.append_(UnitGameResources.ICON);
        BasicGameResources.stringBuffer.append_(string_);
        BasicGameResources.stringBuffer.append_(this.ICON_SIZE);
        this.RESOURCE_ICON = JR.toString(BasicGameResources.stringBuffer);
        BasicGameResources.stringBuffer.delete_(0, BasicGameResources.stringBuffer.length());
        BasicGameResources.stringBuffer.append_(ROOT);
        BasicGameResources.stringBuffer.append_(UnitGameResources.ICON_BUILD);
        BasicGameResources.stringBuffer.append_(string_);
        BasicGameResources.stringBuffer.append_(this.ICON_SIZE);
        this.RESOURCE_ICON_BUILD = JR.toString(BasicGameResources.stringBuffer);
        }
    

        public override String getString()
        {
        if (AndroidUtil.isAndroid())
        {
            return GameGraphicsResourceUtil.getInstance().getStringForFeature(GraphicsFeatureFactory.getInstance().SPRITE_QUARTER_ROTATION_GRAPHICS);
        }
        else
        {
            return base.getString();
        }
        }
    }
}

