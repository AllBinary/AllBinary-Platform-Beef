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

    public class FrameLog
    {
        public Object frame;
        public StringMaker infoStringBuffer;
        public StringMaker actionsStringBuffer;
        public static int8[] frameBytes;
        public static int8[] info;
        public static int8[] actions;

        static this()
        {
            FrameLog.frameBytes = JString.getBytes(JString.newString("Frame: "));
            FrameLog.info = JString.getBytes(JString.newString("Info: \n"));
            FrameLog.actions = JString.getBytes(JString.newString("Actions: \n"));
        }

        public void jfields_FrameLog()
        {
            this.infoStringBuffer = new StringMaker();
            this.actionsStringBuffer = new StringMaker();
        }
    

        public this(Object frame)
        {
            this.jfields_FrameLog();
        this.frame = frame;
        }
    

        public virtual void addInfo(String infoString)
        {
        this.infoStringBuffer.append_(infoString);
        }
    

        public virtual void addActions(BasicArrayList vectorOfStrings)
        {
        int32 size = vectorOfStrings.size();
        for (int32 index = 0; index < size; index++)
        {
            this.addAction(((String)(Object)(vectorOfStrings.get(index))));
        }
        }
    

        public virtual void addAction(String action)
        {
        this.actionsStringBuffer.append_(action);
        this.actionsStringBuffer.append_(CommonSeps.getInstance().NEW_LINE);
        }
    

        public virtual void write()
        {
        StringMaker filePathStringBuffer = new StringMaker();
        filePathStringBuffer.append_(ImageOutputData.SAVE_PATH);
        filePathStringBuffer.append_(LongUtil.fillIn(JR.toString(this.frame)));
        filePathStringBuffer.append_(".txt");
        String filePath = JR.toString(filePathStringBuffer);
        FileOutputStream fileOutputStream = new FileOutputStream(new File(filePath));
        fileOutputStream.write(FrameLog.frameBytes);
        fileOutputStream.write(JString.getBytes(JR.toString(this.getFrame())));
        fileOutputStream.write(((char16)'\n'));
        fileOutputStream.write(FrameLog.info);
        fileOutputStream.write(JString.getBytes(JR.toString(this.infoStringBuffer)));
        fileOutputStream.write(((char16)'\n'));
        fileOutputStream.write(FrameLog.actions);
        fileOutputStream.write(JString.getBytes(JR.toString(this.actionsStringBuffer)));
        fileOutputStream.close();
        }
    

        public virtual Object getFrame()
        {
        return this.frame;
        }
    }
}

