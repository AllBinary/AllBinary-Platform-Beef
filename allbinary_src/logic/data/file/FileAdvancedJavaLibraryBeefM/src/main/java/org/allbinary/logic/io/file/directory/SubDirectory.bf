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

    public class SubDirectory
    {
        public Directory directory;
        public static SubDirectory instance;

        static this()
        {
            SubDirectory.instance = new SubDirectory();
        }

        public void jfields_SubDirectory()
        {
            this.directory = Directory.getInstance();
        }
    

        public static SubDirectory getInstance()
        {
        return SubDirectory.instance;
        }
    

        public this()
        {
            this.jfields_SubDirectory();
        }
    

        public virtual BasicArrayList search(FileFilter fileFilter, AbFile file)
        {
        return this.directory.search(fileFilter, file, true);
        }
    

        public virtual BasicArrayList search(AbFile file)
        {
        return this.directory.search(file, true);
        }
    

        public virtual BasicArrayList search(String searchValue, AbFile file)
        {
        return this.directory.search(searchValue, file, true);
        }
    

        public virtual BasicArrayList search(int32 level, AbFile file)
        {
        return this.directory.search(level, file, true);
        }
    

        public static String toString(BasicArrayList files)
        {
        StringMaker stringBuffer = new StringMaker();
        String NEW_LINE = CommonSeps.getInstance().NEW_LINE;
        int32 size = files.size();
        for (int32 index = 0; index < size; index++)
        {
            AbFile file = ((AbFile)(Object)(files.get(index)));
            stringBuffer.append_(file.getPath());
            stringBuffer.append_(NEW_LINE);
        }
        return JR.toString(stringBuffer);
        }
    }
}

