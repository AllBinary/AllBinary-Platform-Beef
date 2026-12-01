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

    public class FileUploadData
    {
        public String FILE;
        public String UPLOAD_TO_FILE_PATH;
        public String FILE_DATA;
        public static FileUploadData instance;

        static this()
        {
            FileUploadData.instance = new FileUploadData();
        }

        public this()
        {
            this.jfields_FileUploadData();
        }

        public void jfields_FileUploadData()
        {
            this.FILE = "download_file_permissions.xml";
            this.UPLOAD_TO_FILE_PATH = "FILE_UPLOAD_UPLOAD_TO_FILE_PATH";
            this.FILE_DATA = "FILE_UPLOAD_FILE_DATA";
        }
    

        public static FileUploadData getInstance()
        {
        return FileUploadData.instance;
        }
    }
}

