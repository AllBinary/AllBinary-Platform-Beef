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

    public class JarUtil
    {
        public URL jarURL;
    

        public this(URL jarURL)
        {
        this.jarURL = jarURL;
        }
    

        public virtual void show()
        {
        int8[] cache = new int8[1024];
        {
            URLConnection conn = this.jarURL.openConnection();
            JarInputStream jis = new JarInputStream(conn.getInputStream());
            while (true)
            {
                JarEntry entry = jis.getNextJarEntry();
                if (entry != null)
                {
                    if (!(entry.isDirectory()))
                    {
                        int32 offset = 0;
                        int32 i = 0;
                        while (((i = jis.read(cache, offset, ((int32)cache.Count) - offset))) != (-1))
                        {
                            offset += i;
                            if (offset >= ((int32)cache.Count))
                            {
                                int8[] newcache = new int8[((int32)cache.Count) + 1024];
                                JSystem.arraycopy(cache, 0, newcache, 0, ((int32)cache.Count));
                                cache = newcache;
                            }
                        }
                        int8[] tmp = new int8[offset];
                        JSystem.arraycopy(cache, 0, tmp, 0, offset);
                        JSystem.out_.println(entry.getName());
                    }
                }
                else
                {
                    break;
                }
            }
        }
        if (JR.jcatching)
        {
            JIOException ex = (JIOException)(JR.jcaught);
            JSystem.err.println(ex);
            ex.printStackTrace();
        }
        }
    

        public static void main(String[] args)
        {
        new JarUtil(new URL("file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar")).show();
        }
    }
}

