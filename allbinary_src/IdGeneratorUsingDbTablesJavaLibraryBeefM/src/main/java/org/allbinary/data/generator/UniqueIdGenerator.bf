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

    public class UniqueIdGenerator : IdGeneratorInterface
    {
        public LogUtil logUtil;
        public IdGeneratorEntity idGeneratorEntity;
        public String name;
        public const String EXT = ".unq";

        public void jfields_UniqueIdGenerator()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_UniqueIdGenerator();
        this.idGeneratorEntity = ((IdGeneratorEntity)(Object)(IdGeneratorEntityFactory.getInstance()));
        }
    

        public virtual void initialize(int32 value)
        {
        {
            BasicArrayList vector = new BasicArrayListD();
            vector.add(this.name);
            vector.add(JString.toString(JLong.valueOf(value)));
            this.idGeneratorEntity.insert(vector);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().IDLOGGING))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, "initialize", e);
            }
        }
        }
    

        public virtual void setFile(String filePathName, String name)
        {
        this.name = name;
        }
    

        public virtual String getNext()
        {
        {
            Object idLong = this.idGeneratorEntity.get(this.name);
            Object newValue = JLong.valueOf(JR.longValue(idLong) + 1);
            this.idGeneratorEntity.update(this.name, newValue);
            return JR.toString(idLong);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().IDLOGGING))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, "getNext", e);
            }
            return "Error";
        }
        }
    }
}

