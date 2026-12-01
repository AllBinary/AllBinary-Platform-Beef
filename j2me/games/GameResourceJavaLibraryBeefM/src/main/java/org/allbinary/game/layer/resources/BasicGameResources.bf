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

    public class BasicGameResources
    {
        public LogUtil logUtil;
        public String RESOURCE;
        public String RESOURCE_DESTROY;
        public static StringMaker stringBuffer;

        static this()
        {
            BasicGameResources.stringBuffer = new StringMaker();
        }

        public void jfields_BasicGameResources()
        {
            this.logUtil = LogUtil.getInstance();
            this.RESOURCE = StringUtil.getInstance().EMPTY_STRING;
            this.RESOURCE_DESTROY = StringUtil.getInstance().EMPTY_STRING;
        }
    

        public this()
        {
            this.jfields_BasicGameResources();
        }
    

        public virtual void init(String ROOT, String[] SIZE)
        {
        {
            int32 scale = GameConfigurationCentral.getInstance().SCALE.getValue().intValue();
            if ((scale > 1) && ((scale - 1) < ((int32)SIZE.Count)))
            {
                this.append_(ROOT, SIZE[scale - 1]);
            }
            else
            {
                { JR.Throw(new JException(JR.toString(new StringMaker().append_("Invalid Value: ").appendint(scale)))); return; }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.INIT, e);
        }
        }
    

        public virtual void append_(String ROOT, String sizeString)
        {
        String DESTROY = "_destroy";
        String string_ = this.getString();
        BasicGameResources.stringBuffer.delete_(0, BasicGameResources.stringBuffer.length());
        BasicGameResources.stringBuffer.append_(ROOT);
        BasicGameResources.stringBuffer.append_(string_);
        BasicGameResources.stringBuffer.append_(sizeString);
        this.RESOURCE = JR.toString(BasicGameResources.stringBuffer);
        BasicGameResources.stringBuffer.delete_(0, BasicGameResources.stringBuffer.length());
        BasicGameResources.stringBuffer.append_(ROOT);
        BasicGameResources.stringBuffer.append_(DESTROY);
        BasicGameResources.stringBuffer.append_(string_);
        BasicGameResources.stringBuffer.append_(sizeString);
        this.RESOURCE_DESTROY = JR.toString(BasicGameResources.stringBuffer);
        }
    

        public virtual String getString()
        {
        return GameGraphicsResourceUtil.getInstance().getName();
        }
    }
}

