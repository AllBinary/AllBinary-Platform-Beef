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

    public class LogoImageFileUtil
    {
        public Directory directory;
        public String fileName;
        public AbPath imageFileAbPath;

        public void jfields_LogoImageFileUtil()
        {
            this.directory = Directory.getInstance();
        }
    

        public this(AbPath imageAbPath, String imageFile)
        {
            this.jfields_LogoImageFileUtil();
        this.fileName = imageFile;
        this.imageFileAbPath = imageAbPath;
        }
    

        public virtual void saveFiles(FileItem fileItem)
        {
        if (this.fileName == null)
        {
            { JR.Throw(new JException("Image File Name Was Null")); return; }
        }
        if (!(this.directory.create(this.imageFileAbPath)))
        {
            { JR.Throw(new JException("Unable to save file to non creatable directory")); return; }
        }
        AbFile originalImageFile = AbFile.createAbFile(JR.cat(JR.str(JR.toString(this.imageFileAbPath)), JR.str(this.fileName)));
        originalImageFile.createNewFile();
        FileUtil.getInstance().write(new ByteArrayInputStream(fileItem.get()), originalImageFile);
        }
    }
}

