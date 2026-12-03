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

    public class CommandUriAction
    {
        public LogUtil logUtil;
        public ABHashtable hashtable;
        public static CommandUriAction instance;

        static this()
        {
            CommandUriAction.instance = new CommandUriAction();
        }

        public this()
        {
            this.jfields_CommandUriAction();
        }

        public void jfields_CommandUriAction()
        {
            this.logUtil = LogUtil.getInstance();
            this.hashtable = StdUtil.getInstance().createHashtable();
        }
    

        public static CommandUriAction getInstance()
        {
        return CommandUriAction.instance;
        }
    

        public virtual void add(Command command, String url)
        {
        this.hashtable.put(command, url);
        }
    

        public virtual void process(Command command)
        {
        {
            Intent intent = this.getIntent(command);
            ResourceUtil.getInstance().getContext().startActivity(intent);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
        }
        }
    

        public virtual Intent getIntent(Command command)
        {
        String url = ((String)(Object)(this.hashtable.get(command)));
        Uri uri = Uri.parse(url);
        Intent intent = new Intent(Intent.ACTION_VIEW, uri);
        return intent;
        }
    }
}

