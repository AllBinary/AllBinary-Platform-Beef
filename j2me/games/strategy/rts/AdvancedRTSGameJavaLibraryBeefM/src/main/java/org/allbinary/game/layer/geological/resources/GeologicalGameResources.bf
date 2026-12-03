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

    public class GeologicalGameResources : BasicGameResources
    {
        public static Object instance;

        static this()
        {
            GeologicalGameResources.instance = NullUtil.getInstance().NULL_OBJECT;
        }
    

        public static BasicGameResources getInstance()
        {
        if (JR.same(GeologicalGameResources.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            GeologicalGameResources.instance = new GeologicalGameResources();
        }
        return ((GeologicalGameResources)(Object)(GeologicalGameResources.instance));
        }
    

        public this()
        {
        String ROOT = "/resource";
        String SMALL = "_20_by_20.png";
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

