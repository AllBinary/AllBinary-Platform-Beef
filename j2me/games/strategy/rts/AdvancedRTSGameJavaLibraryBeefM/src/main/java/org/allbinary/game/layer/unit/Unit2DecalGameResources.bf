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

    public class Unit2DecalGameResources : BasicGameResources
    {
        public static Object instance;

        static this()
        {
            Unit2DecalGameResources.instance = NullUtil.getInstance().NULL_OBJECT;
        }
    

        public static BasicGameResources getInstance()
        {
        if (JR.same(Unit2DecalGameResources.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            Unit2DecalGameResources.instance = new Unit2DecalGameResources();
        }
        return ((Unit2DecalGameResources)(Object)(Unit2DecalGameResources.instance));
        }
    

        public this()
        {
        String ROOT = "/unit_decal";
        String SMALL = "_30_by_30.png";
        String MEDIUM = SMALL;
        String SIZE_FOUR = SMALL;
        String SIZE_FIVE = SMALL;
        String SIZE_SIX = SMALL;
        String[] SIZE = new String[] (SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX);
        base.init(ROOT, SIZE);
        }
    

        public override void append_(String ROOT, String sizeString)
        {
        base.append_(ROOT, sizeString);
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

