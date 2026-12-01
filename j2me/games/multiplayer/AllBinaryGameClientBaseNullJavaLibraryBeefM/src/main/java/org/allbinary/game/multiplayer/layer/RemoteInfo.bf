// Generated Code Do Not Modify
// 
// To change this license header, choose License Headers in Project Properties. 
// To change this template file, choose Tools | Templates 
// and open the template in the editor.  
namespace AllBinary
{

    public class RemoteInfo
    {
        public const int32 NEW_PLAYER_ID = 0;
        public static RemoteInfo REMOTE_INFO;

        static this()
        {
            RemoteInfo.REMOTE_INFO = new RemoteInfo(StringUtil.getInstance().EMPTY_STRING, -1, -1, RemoteInfo.NEW_PLAYER_ID);
        }
    

        public this(String username, int32 actorSessionId, int32 playerInputId, int32 id)
        {
        }
    }
}

