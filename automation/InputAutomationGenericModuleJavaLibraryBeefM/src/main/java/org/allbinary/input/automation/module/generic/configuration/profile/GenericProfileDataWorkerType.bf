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

    public class GenericProfileDataWorkerType : GenericProfileDataWorkerTypeInterface
    {
        public String name;
        public static HashMap hashMap;
        public static GenericProfileDataWorkerType SAVED_CAPTURE;
        public static GenericProfileDataWorkerType SCREEN_CAPTURE;
        public static GenericProfileDataWorkerType COMPARISON;
        public static GenericProfileDataWorkerType MOTION;

        static this()
        {
            GenericProfileDataWorkerType.hashMap = StdUtil.getInstance().createHashMap();
            GenericProfileDataWorkerType.SAVED_CAPTURE = SavedCaptureGenericProfileDataWorkerType.SAVED_CAPTURE;
            GenericProfileDataWorkerType.SCREEN_CAPTURE = new GenericProfileDataWorkerType(JR.cat("Screen ", JR.str(InputImageType.CAPTURE.getName())));
            GenericProfileDataWorkerType.COMPARISON = new GenericProfileDataWorkerType(InputImageType.COMPARISON.getName());
            GenericProfileDataWorkerType.MOTION = new GenericProfileDataWorkerType(InputImageType.MOTION.getName());
        }
    

        public this(String name)
        {
        this.setName(name);
        GenericProfileDataWorkerType.hashMap.put(this.getName(), this);
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual void setName(String name)
        {
        this.name = name;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node node = ModDomHelper.createTextNode(document, GenericProfileDataWorkerData.NAME, this.name);
        return node;
        }
    

        public override String toString()
        {
        return JR.cat("GenericProfileDataWorkerType: ", JR.str(this.getName()));
        }
    

        public static GenericProfileDataWorkerType getInstance(Node node)
        {
        String name = DomNodeHelper.getTextNodeValue(node);
        return ((GenericProfileDataWorkerType)(Object)(GenericProfileDataWorkerType.hashMap.get(name)));
        }
    }
}

