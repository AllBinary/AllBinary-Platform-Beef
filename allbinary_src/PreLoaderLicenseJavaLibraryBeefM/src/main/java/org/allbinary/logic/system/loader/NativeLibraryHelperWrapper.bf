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

    public class NativeLibraryHelperWrapper
    {
        public String libraryName;
        public ClassLoader loader;
        public Object anyType;
    

        public this(String libraryName)
        {
        this.setLibraryName(libraryName);
        }
    

        public virtual void load()
        {
        Object[] params_ = new Object[1];
        params_[0] = this.getLibraryName();
        String[] classes = new String[1];
        classes[0] = JR.getClass(this.getLibraryName());
        this.loader = new NativeLibraryClassLoader(ClassLoader.getSystemClassLoader());
        String myClass = this.loader.loadClass("dynamic.NativeLibraryHelper");
        Constructor constructor = myClass.getConstructor(classes);
        this.anyType = constructor.newInstance(params_);
        CommonStrings commonStrings = CommonStrings.getInstance();
        Method method = JR.getClass(this.anyType).getMethod(commonStrings.LOAD, null);
        method.invoke(this.anyType, null);
        }
    

        public virtual void unload()
        {
        this.anyType = null;
        this.loader = null;
        JSystem.gc();
        JSystem.gc();
        }
    

        public override String toString()
        {
        return JR.cat("Library: ", JR.str(this.getLibraryName()));
        }
    

        public virtual String getLibraryName()
        {
        return this.libraryName;
        }
    

        public virtual void setLibraryName(String libraryName)
        {
        this.libraryName = libraryName;
        }
    }
}

