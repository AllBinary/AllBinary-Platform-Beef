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

    public class DataOutputStreamFactory
    {
        public static DataOutputStreamFactory instance;

        static this()
        {
            DataOutputStreamFactory.instance = new DataOutputStreamFactory();
        }

        public this()
        {
        }
    

        public static DataOutputStreamFactory getInstance()
        {
        return DataOutputStreamFactory.instance;
        }
    

        public virtual AbDataOutputStream getInstanceForAbFile(AbFile file)
        {
        AbFileOutputStream idFileOutputStream = AbFileOutputStream.createFromAbFile(file);
        AbDataOutputStream idOutData = new AbDataOutputStream(idFileOutputStream);
        return idOutData;
        }
    

        public virtual AbDataOutputStream getInstance(String filePath, String fileName)
        {
        FileStreamFactory fileStreamFactory = FileStreamFactory.getInstance();
        AbFileOutputStream fileOutputStream = fileStreamFactory.getFileOutputStreamInstance(filePath, fileName);
        AbDataOutputStream idOutData = new AbDataOutputStream(fileOutputStream);
        return idOutData;
        }
    }
}

