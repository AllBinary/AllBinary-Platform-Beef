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

    public class FileTableMapping : TableMappingInterface
    {
        public AbFile file;
    

        public this(AbFile file)
        {
        this.file = file;
        }
    

        public virtual Object getKey()
        {
        return ((Object)(this.file.getPath()));
        }
    

        public virtual BasicArrayList toVector()
        {
        BasicArrayList filePropertyVector = new BasicArrayListD();
        filePropertyVector.add(this.file.getAbsolutePath());
        filePropertyVector.add(this.file.getCanonicalPath());
        filePropertyVector.add(this.file.getName());
        filePropertyVector.add(this.file.getParent());
        filePropertyVector.add(this.file.getPath());
        return filePropertyVector;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap filePropertyHashMap = StdUtil.getInstance().createHashMap();
        AbPathData pathData = AbPathData.getInstance();
        PathUtil pathUtil = PathUtil.getInstance();
        String rootFileName = pathData.getNameFromPath(pathUtil.getWithoutExtension(this.file.getPath()));
        FileData fileData = FileData.getInstance();
        filePropertyHashMap.put(fileData.ROOT_NAME, rootFileName);
        filePropertyHashMap.put(fileData.ISFILE, JString.toString(JBoolean.valueOf(this.file.isFile())));
        filePropertyHashMap.put(fileData.ISDIRECTORY, JString.toString(JBoolean.valueOf(this.file.isDirectory())));
        filePropertyHashMap.put(fileData.ISHIDDEN, JString.toString(JBoolean.valueOf(this.file.isHidden())));
        filePropertyHashMap.put(fileData.ISABSOLUTE, JString.toString(JBoolean.valueOf(this.file.isAbsolute())));
        filePropertyHashMap.put(fileData.ABSOLUTE_PATH, this.file.getAbsolutePath());
        filePropertyHashMap.put(fileData.CANONICAL_PATH, this.file.getCanonicalPath());
        filePropertyHashMap.put(fileData.NAME, this.file.getName());
        filePropertyHashMap.put(fileData.PARENT, this.file.getParent());
        filePropertyHashMap.put(fileData.PATH, this.file.getPath());
        return filePropertyHashMap;
        }
    }
}

