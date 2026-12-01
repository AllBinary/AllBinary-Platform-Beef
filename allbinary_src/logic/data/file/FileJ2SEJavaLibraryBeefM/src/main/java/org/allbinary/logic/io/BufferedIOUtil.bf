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

    public class BufferedIOUtil
    {

        public this()
        {
        }
    

        public static void copy(AbFile backupFile, AbFile backupFileBak)
        {
        String line = StringUtil.getInstance().EMPTY_STRING;
        BufferedWriter tmpOut = new BufferedWriter(new FileWriter(AbFileNativeUtil.get(backupFileBak)));
        BufferedReader tmpIn = new BufferedReader(new FileReader(AbFileNativeUtil.get(backupFile)));
        while (tmpIn.ready())
        {
            line = tmpIn.readLine();
            tmpOut.write(line, 0, JString.length(line));
            tmpOut.newLine();
        }
        tmpOut.flush();
        }
    }
}

