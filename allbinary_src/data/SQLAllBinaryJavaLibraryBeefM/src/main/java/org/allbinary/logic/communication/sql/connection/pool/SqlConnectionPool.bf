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

    public class SqlConnectionPool
    {
        public LogUtil logUtil;
        public StdUtil stdUtil;
        public HashMap connectionHashMap;
        public String FIRST_NEW_CONNECTION_CREATED;
        public String FIRST;
        public String NEW_CONNECTION_FOR;
        public String CREATED;
        public String NUMBER_OF_SQL_CONNECTIONS_FOR;
        public String NUMBER_OF_SQL_CONNECTION_VECTORS;
        public String IS;
        public String CONNECTION_ALLREADY_CLOSED;
        public String METHOD_GET;
        public String METHOD_ADD;
        public static SqlConnectionPool instance;

        static this()
        {
            SqlConnectionPool.instance = new SqlConnectionPool();
        }

        public void jfields_SqlConnectionPool()
        {
            this.logUtil = LogUtil.getInstance();
            this.stdUtil = StdUtil.getInstance();
            this.connectionHashMap = null;
            this.FIRST_NEW_CONNECTION_CREATED = "First New Connection Created: ";
            this.FIRST = "First ";
            this.NEW_CONNECTION_FOR = "New Connection For ";
            this.CREATED = " Created";
            this.NUMBER_OF_SQL_CONNECTIONS_FOR = "Number Of Sql Connections for: ";
            this.NUMBER_OF_SQL_CONNECTION_VECTORS = "Number Of Sql Connection Vectors: ";
            this.IS = " is ";
            this.CONNECTION_ALLREADY_CLOSED = "Connection AllReady Closed";
            this.METHOD_GET = "get()";
            this.METHOD_ADD = "add()";
        }
    

        public static SqlConnectionPool getInstance()
        {
        return SqlConnectionPool.instance;
        }
    

        public this()
        {
            this.jfields_SqlConnectionPool();
        }
    

        public virtual Connection get(String url)
        {
        if (this.connectionHashMap == null)
        {
            this.connectionHashMap = this.stdUtil.createHashMap();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL))
            {
                this.logUtil.putF(JR.cat(JR.str(this.FIRST_NEW_CONNECTION_CREATED), JR.str(url)), this, this.METHOD_GET);
            }
            return DriverManager.getConnection(url);
        }
        else
        {
            BasicArrayList connectionVector = ((BasicArrayList)(Object)(this.connectionHashMap.get(url)));
            if (connectionVector == null)
            {
                connectionVector = new BasicArrayListD();
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL))
                {
                    StringMaker stringBuffer = new StringMaker();
                    stringBuffer.append_(this.FIRST);
                    stringBuffer.append_(this.NEW_CONNECTION_FOR);
                    stringBuffer.append_(url);
                    stringBuffer.append_(this.CREATED);
                    this.logUtil.putF(JR.toString(stringBuffer), this, this.METHOD_GET);
                }
                return DriverManager.getConnection(url);
            }
            else if (connectionVector.size() == 0)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL))
                {
                    this.logUtil.putF(JR.toString(new StringMaker().append_(this.NEW_CONNECTION_FOR).append_(url).append_(this.CREATED)), this, this.METHOD_GET);
                }
                return DriverManager.getConnection(url);
            }
            else
            {
                StringMaker stringBuffer = new StringMaker();
                int32 size = connectionVector.size();
                for (int32 i = 0; i < size; i++)
                {
                    Connection sqlConnection = ((Connection)(Object)(connectionVector.get(i)));
                    if (!(sqlConnection.isClosed()))
                    {
                        connectionVector.remove(sqlConnection);
                        this.connectionHashMap.put(url, connectionVector);
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL))
                        {
                            stringBuffer.delete_(0, stringBuffer.length());
                            stringBuffer.append_(this.NUMBER_OF_SQL_CONNECTIONS_FOR);
                            stringBuffer.append_(url);
                            stringBuffer.append_(this.IS);
                            stringBuffer.appendint(connectionVector.size());
                            this.logUtil.putF(JR.cat(JR.str(this.NUMBER_OF_SQL_CONNECTION_VECTORS), JR.str(this.connectionHashMap.size())), this, this.METHOD_GET);
                            this.logUtil.putF(JR.toString(stringBuffer), this, this.METHOD_GET);
                        }
                        return ((Connection)(Object)(sqlConnection));
                    }
                }
            }
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(this.NEW_CONNECTION_FOR);
            stringBuffer.append_(url);
            stringBuffer.append_(this.CREATED);
            this.logUtil.putF(JR.toString(stringBuffer), this, this.METHOD_GET);
        }
        return DriverManager.getConnection(url);
        }
    

        public virtual void add(String url, Connection sqlConnection)
        {
        if (!(sqlConnection.isClosed()))
        {
            BasicArrayList connectionVector = null;
            if (this.connectionHashMap == null)
            {
                this.connectionHashMap = this.stdUtil.createHashMap();
                connectionVector = new BasicArrayListD();
                connectionVector.add(sqlConnection);
            }
            else
            {
                connectionVector = ((BasicArrayList)(Object)(this.connectionHashMap.get(url)));
                if (connectionVector == null)
                {
                    connectionVector = new BasicArrayListD();
                }
                connectionVector.add(sqlConnection);
                this.connectionHashMap.put(url, connectionVector);
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_(this.NUMBER_OF_SQL_CONNECTIONS_FOR);
                stringBuffer.append_(url);
                stringBuffer.append_(this.IS);
                stringBuffer.appendint(connectionVector.size());
                this.logUtil.putF(JR.cat(JR.str(this.NUMBER_OF_SQL_CONNECTION_VECTORS), JR.str(this.connectionHashMap.size())), this, this.METHOD_ADD);
                this.logUtil.putF(JR.toString(stringBuffer), this, this.METHOD_ADD);
            }
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL))
        {
            this.logUtil.putF(this.CONNECTION_ALLREADY_CLOSED, this, this.METHOD_ADD);
        }
        }
    }
}

