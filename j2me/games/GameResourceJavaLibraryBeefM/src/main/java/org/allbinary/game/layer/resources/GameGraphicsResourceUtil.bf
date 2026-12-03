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

    public class GameGraphicsResourceUtil
    {
        public LogUtil logUtil;
        public String SPRITE;
        public String QUARTER;
        public String name;
        public static Object instance;

        static this()
        {
            GameGraphicsResourceUtil.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_GameGraphicsResourceUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.SPRITE = "_sprite";
            this.QUARTER = "_quarter";
            this.name = StringUtil.getInstance().EMPTY_STRING;
        }
    

        public static GameGraphicsResourceUtil getInstance()
        {
        if (JR.same(GameGraphicsResourceUtil.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            GameGraphicsResourceUtil.instance = new GameGraphicsResourceUtil();
        }
        return ((GameGraphicsResourceUtil)(Object)(GameGraphicsResourceUtil.instance));
        }
    

        public this()
        {
            this.jfields_GameGraphicsResourceUtil();
        {
            this.name = this.getString();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
        }
    

        public String getString()
        {
        GraphicsFeatureFactory graphicsFeatureFactory = GraphicsFeatureFactory.getInstance();
        GraphicsFeature graphicsFeature = graphicsFeatureFactory.NONE;
        Features features = Features.getInstance();
        if (features.isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS))
        {
            graphicsFeature = graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS;
        }
        else if (features.isFeature(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS))
        {
            graphicsFeature = graphicsFeatureFactory.SPRITE_FULL_GRAPHICS;
        }
        else if (features.isFeature(graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS))
        {
            graphicsFeature = graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS;
        }
        else if (features.isFeature(graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY))
        {
            graphicsFeature = graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY;
        }
        return this.getStringForFeature(graphicsFeature);
        }
    

        public virtual String getStringForFeature(GraphicsFeature graphicsFeature)
        {
        StringMaker stringBuffer = new StringMaker();
        GraphicsFeatureFactory graphicsFeatureFactory = GraphicsFeatureFactory.getInstance();
        stringBuffer.delete_(0, stringBuffer.length());
        Features features = Features.getInstance();
        if (features.isFeature(graphicsFeatureFactory.VECTOR_GRAPHICS))
        {
        }
        else if (features.isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS))
        {
            if ((JR.same(graphicsFeature, graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS)) || (JR.same(graphicsFeature, graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY)))
            {
            }
            else if (JR.same(graphicsFeature, graphicsFeatureFactory.SPRITE_FULL_GRAPHICS))
            {
                stringBuffer.append_(this.SPRITE);
            }
            else if (JR.same(graphicsFeature, graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS))
            {
                stringBuffer.append_(this.QUARTER);
                stringBuffer.append_(this.SPRITE);
            }
            else
            {
                { JR.Throw(new JException("None/Unknown Sub Image Resource Type Specified")); return default; }
            }
        }
        else if (OpenGLFeatureUtil.getInstance().isAnyThreed())
        {
            stringBuffer.append_(CanvasStrings.getInstance().OBJ_MODEL);
        }
        else
        {
            { JR.Throw(new JException("None/Unknown Main Image Resource Type Specified")); return default; }
        }
        return JR.toString(stringBuffer);
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    }
}

