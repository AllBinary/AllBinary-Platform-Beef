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

    public class ResourceUtil
    {
        public LogUtil logUtil;
        public Object context;
        public Object resources;
        public ABHashtable hashMap;
        public static ResourceUtil instance;

        static this()
        {
            ResourceUtil.instance = new ResourceUtil();
        }

        public void jfields_ResourceUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.context = NullUtil.getInstance().NULL_OBJECT;
            this.resources = NullUtil.getInstance().NULL_OBJECT;
            this.hashMap = StdUtil.getInstance().createHashtable();
        }
    

        public static ResourceUtil getInstance()
        {
        return ResourceUtil.instance;
        }
    

        public this()
        {
            this.jfields_ResourceUtil();
        }
    

        public virtual void setLoadingPaths(String path, String ext)
        {
        this.logUtil.putF(CommonStrings.getInstance().NOT_IMPLEMENTED, this, "setLoadingPaths");
        }
    

        public virtual Context getContext()
        {
        return ((Context)(Object)(this.context));
        }
    

        public virtual void setContextFromActivity(Activity activity)
        {
        this.context = activity;
        }
    

        public virtual void setContext(Context aContext)
        {
        this.context = aContext;
        }
    

        public virtual Object getResourceId(String resource)
        {
        Object value = ((Object)(this.hashMap.get(resource)));
        if (DebugFactory.getInstance() != NoDebug.getInstance())
        {
            PreLogUtil.put(JR.toString(new StringMaker().append_(resource).append_(CommonSeps.getInstance().COLON).append_(JR.toString(value))), this, "getResourceId");
        }
        return value;
        }
    

        public virtual void addResource(String resource, Object value)
        {
        if (DebugFactory.getInstance() != NoDebug.getInstance())
        {
            PreLogUtil.put(JR.toString(new StringMaker().append_(resource).append_(CommonSeps.getInstance().COLON).append_(JR.toString(value))), this, "addResource");
            if (this.containsDuplicate(resource, value))
            {
                ForcedLogUtil.log(JR.toString(new StringMaker().append_("Found Duplicate Resource: ").append_(resource)), this);
            }
        }
        this.hashMap.put(resource, value);
        }
    

        public bool containsDuplicate(String resource, Object value)
        {
        Object[] objectArray = HashtableUtil.getInstance().getKeysAsArray(this.hashMap);
        for (int32 index = ((int32)objectArray.Count); (--index) >= 0; )
        {
            Object integer = ((Object)(this.hashMap.get(((Object)(objectArray[index])))));
            if (!JR.same(resource, objectArray[index]))
            {
                if (!JR.same(value, integer))
                {
                    if (JR.intValue(value) == JR.intValue(integer))
                    {
                        return true;
                    }
                }
            }
        }
        return false;
        }
    

        public virtual void setResources(Resources resources)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_("Resource Loader: ").append_(JR.getClass(resources))), this, "setResources");
        this.resources = resources;
        }
    

        public virtual InputStream getResourceAsStream(String resource)
        {
        Object integer = ((Object)(this.hashMap.get(resource)));
        int32 id = JR.intValue(integer);
        Resources resources = (((Resources)(Object)(this.resources)));
        InputStream inputStream = resources.openRawResource(id);
        if (inputStream != null)
        {
            return inputStream;
        }
        return inputStream;
        }
    }
}

